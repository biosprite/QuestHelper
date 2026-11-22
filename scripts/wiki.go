package main

import (
	"fmt"
	"net/http"
	"net/url"
	"os"
	"regexp"
	"strconv"
	"strings"
	"time"
	"unicode"

	"golang.org/x/net/html"
)

type SkillReq struct {
	Type      string
	Level     int
	Boostable bool
}

type XPReward struct {
	Type   string
	Amount int
}

type CombatReq struct {
	Name    string
	IDConst string
	Level   int
}

var skillNames = []string{
	"Attack", "Strength", "Defence", "Constitution", "Ranged", "Prayer", "Magic",
	"Cooking", "Woodcutting", "Fletching", "Fishing", "Firemaking", "Crafting",
	"Smithing", "Mining", "Herblore", "Agility", "Thieving", "Slayer", "Farming",
	"Runecrafting", "Hunter", "Construction", "Summoning", "Dungeoneering",
	"Divination", "Invention", "Archaeology", "Necromancy",
}

func skillEnum(name string) string {
	typ := strings.ToUpper(name)
	if typ == "CONSTITUTION" {
		return "HITPOINTS"
	}
	return typ
}

var (
	// No trailing \b: the wiki cells can render as "30 Agility72 Fishing".
	skillRe      = regexp.MustCompile("(\\d{1,3})\\s*(" + strings.Join(skillNames, "|") + ")")
	combatRe     = regexp.MustCompile("([^()\\n]+?)\\s*\\(level\\s*(\\d+)\\)")
	questPointRe = regexp.MustCompile("(?i)^(\\d+)\\s+quest\\s+points?")
)

var (
	skipHeadings = map[string]bool{"contents": true, "overview": true}
	stopHeadings = map[string]bool{"rewards": true, "required for completing": true}
)

type block struct {
	kind string // "h2", "h3", or the element's tag name
	text string
	node *html.Node
}

func wikiURL(questName string) string {
	title := strings.ReplaceAll(strings.TrimSpace(questName), " ", "_")
	return "https://runescape.wiki/w/" + url.PathEscape(title) + "/Quick_guide"
}

func applyWiki(q *QuestData, overrideURL string) {
	pageURL := overrideURL
	if pageURL == "" {
		pageURL = wikiURL(q.FriendlyName)
	}

	doc, err := fetchDoc(pageURL)
	if err != nil {
		fmt.Fprintf(os.Stderr, "warning: wiki fetch failed, continuing without it: %v\n", err)
		return
	}

	blocks := contentBlocks(doc)
	q.Sections = extractSections(blocks)
	q.QuestPoints, q.Experience, q.Unlocks = extractRewards(blocks)
	q.Skills = extractSkills(doc)
	q.Combat = extractCombat(doc)

	fmt.Printf("wiki (%s): %d sections, %d skills, %d combat, %d quest points, %d xp rewards, %d other rewards\n",
		pageURL, len(q.Sections), len(q.Skills), len(q.Combat), q.QuestPoints, len(q.Experience), len(q.Unlocks))
}

func fetchDoc(pageURL string) (*html.Node, error) {
	req, err := http.NewRequest(http.MethodGet, pageURL, nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("User-Agent", "quest-template-generator/1.0 (personal tooling)")

	client := &http.Client{Timeout: 20 * time.Second}
	resp, err := client.Do(req)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("%s: %s", pageURL, resp.Status)
	}
	return html.Parse(resp.Body)
}


func extractSections(blocks []block) []string {
	var out []string
	for i, b := range blocks {
		if !isHeading(b.kind) {
			continue
		}
		key := strings.ToLower(b.text)
		if b.kind == "h2" && stopHeadings[key] {
			break
		}
		if b.text == "" || skipHeadings[key] {
			continue
		}
		if b.kind == "h2" && onlyHasSubsections(blocks, i) {
			continue
		}
		out = append(out, b.text)
	}
	return out
}

func onlyHasSubsections(blocks []block, i int) bool {
	for _, b := range blocks[i+1:] {
		if isHeading(b.kind) {
			return b.kind == "h3"
		}
		if b.text != "" {
			return false // has its own content
		}
	}
	return false
}

func extractRewards(blocks []block) (questPoints int, xp []XPReward, unlocks []string) {
	start := -1
	for i, b := range blocks {
		if b.kind == "h2" && strings.EqualFold(b.text, "Rewards") {
			start = i
			break
		}
	}
	if start < 0 {
		return 0, nil, nil
	}

	for _, b := range blocks[start+1:] {
		if isHeading(b.kind) {
			break
		}
		ul := findFirst(b.node, isTag("ul"))
		if ul == nil {
			continue
		}
		for li := ul.FirstChild; li != nil; li = li.NextSibling {
			if li.Type != html.ElementNode || li.Data != "li" {
				continue
			}

			added := false
			for _, sp := range findAll(li, isXPReward) {
				skill := strings.TrimSpace(getAttr(sp, "data-skill"))
				raw := strings.ReplaceAll(strings.TrimSpace(getAttr(sp, "data-xp")), ",", "")
				amount, err := strconv.Atoi(raw)
				if skill == "" || err != nil {
					continue
				}
				xp = append(xp, XPReward{Type: skillEnum(skill), Amount: amount})
				added = true
			}
			if added {
				continue
			}

			text := nodeText(li, "ul", "ol") // top-level text only
			if text == "" {
				continue
			}
			if m := questPointRe.FindStringSubmatch(text); m != nil {
				questPoints, _ = strconv.Atoi(m[1])
				continue
			}
			unlocks = append(unlocks, text)
		}
		break // only the main reward list
	}
	return questPoints, xp, unlocks
}

func extractSkills(doc *html.Node) []SkillReq {
	text := rowText(doc, "Requirements")
	if text == "" {
		return nil
	}

	var out []SkillReq
	index := map[string]int{}
	for _, m := range skillRe.FindAllStringSubmatch(text, -1) {
		level, err := strconv.Atoi(m[1])
		if err != nil {
			continue
		}
		typ := skillEnum(m[2])
		if i, ok := index[typ]; ok {
			if level > out[i].Level {
				out[i].Level = level
			}
			continue
		}
		index[typ] = len(out)
		out = append(out, SkillReq{Type: typ, Level: level})
	}
	return out
}

func extractCombat(doc *html.Node) []CombatReq {
	text := rowText(doc, "Combat")
	if text == "" {
		return nil
	}

	var out []CombatReq
	for _, m := range combatRe.FindAllStringSubmatch(text, -1) {
		name := strings.TrimSpace(m[1])
		level, err := strconv.Atoi(m[2])
		if err != nil || name == "" {
			continue
		}
		out = append(out, CombatReq{Name: name, IDConst: idConst(name), Level: level})
	}
	return out
}

func idConst(name string) string {
	var b strings.Builder
	lastUnderscore := true
	for _, r := range name {
		if unicode.IsLetter(r) || unicode.IsNumber(r) {
			b.WriteRune(unicode.ToUpper(r))
			lastUnderscore = false
		} else if !lastUnderscore {
			b.WriteByte('_')
			lastUnderscore = true
		}
	}
	return strings.TrimRight(b.String(), "_")
}


func isHeading(kind string) bool { return kind == "h2" || kind == "h3" }

func contentBlocks(doc *html.Node) []block {
	root := findFirst(doc, func(n *html.Node) bool {
		return n.Type == html.ElementNode && hasClass(n, "mw-parser-output")
	})
	if root == nil {
		root = doc
	}

	var out []block
	for c := root.FirstChild; c != nil; c = c.NextSibling {
		if c.Type != html.ElementNode {
			continue
		}
		if kind, h := headingIn(c); h != nil {
			out = append(out, block{kind: kind, text: nodeText(h), node: h})
			continue
		}
		out = append(out, block{kind: c.Data, text: nodeText(c), node: c})
	}
	return out
}

func headingIn(n *html.Node) (string, *html.Node) {
	isH := func(x *html.Node) bool {
		return x.Type == html.ElementNode && (x.Data == "h2" || x.Data == "h3")
	}
	if isH(n) {
		return n.Data, n
	}
	if n.Data == "div" && hasClass(n, "mw-heading") {
		if h := findFirst(n, isH); h != nil {
			return h.Data, h
		}
	}
	return "", nil
}

func rowText(doc *html.Node, label string) string {
	for _, tr := range findAll(doc, isTag("tr")) {
		var cells []*html.Node
		for c := tr.FirstChild; c != nil; c = c.NextSibling {
			if c.Type == html.ElementNode && (c.Data == "th" || c.Data == "td") {
				cells = append(cells, c)
			}
		}
		if len(cells) < 2 || !strings.EqualFold(nodeText(cells[0]), label) {
			continue
		}
		parts := make([]string, 0, len(cells)-1)
		for _, c := range cells[1:] {
			parts = append(parts, nodeText(c))
		}
		return strings.Join(parts, " ")
	}
	return ""
}

func isXPReward(n *html.Node) bool {
	return n.Type == html.ElementNode && n.Data == "span" && hasClass(n, "xpreward")
}

func getAttr(n *html.Node, key string) string {
	for _, a := range n.Attr {
		if a.Key == key {
			return a.Val
		}
	}
	return ""
}

func isTag(tag string) func(*html.Node) bool {
	return func(n *html.Node) bool { return n.Type == html.ElementNode && n.Data == tag }
}

func hasClass(n *html.Node, class string) bool {
	for _, a := range n.Attr {
		if a.Key != "class" {
			continue
		}
		for _, c := range strings.Fields(a.Val) {
			if c == class {
				return true
			}
		}
	}
	return false
}

func findFirst(n *html.Node, pred func(*html.Node) bool) *html.Node {
	if n == nil {
		return nil
	}
	if pred(n) {
		return n
	}
	for c := n.FirstChild; c != nil; c = c.NextSibling {
		if r := findFirst(c, pred); r != nil {
			return r
		}
	}
	return nil
}

func findAll(n *html.Node, pred func(*html.Node) bool) []*html.Node {
	var out []*html.Node
	var walk func(*html.Node)
	walk = func(x *html.Node) {
		if pred(x) {
			out = append(out, x)
		}
		for c := x.FirstChild; c != nil; c = c.NextSibling {
			walk(c)
		}
	}
	walk(n)
	return out
}

func nodeText(n *html.Node, skipTags ...string) string {
	var sb strings.Builder
	collectText(n, &sb, skipTags)
	return strings.Join(strings.Fields(sb.String()), " ")
}

func collectText(n *html.Node, sb *strings.Builder, skipTags []string) {
	switch n.Type {
	case html.TextNode:
		sb.WriteString(n.Data)
		return
	case html.ElementNode:
		if hasClass(n, "mw-editsection") || n.Data == "script" || n.Data == "style" {
			return
		}
		for _, t := range skipTags {
			if n.Data == t {
				return
			}
		}
	}
	for c := n.FirstChild; c != nil; c = c.NextSibling {
		collectText(c, sb, skipTags)
	}
	if n.Type == html.ElementNode {
		switch n.Data {
		case "br", "li", "p", "div", "td", "th", "tr":
			sb.WriteByte(' ')
		}
	}
}
