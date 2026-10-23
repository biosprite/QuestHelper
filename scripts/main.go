package main

import (
	_ "embed"
	"encoding/csv"
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"text/template"
	"unicode"
)

//go:embed templates/quest.lua.tmpl
var tmplText string

const lookupFileName = "quest-to-config.csv"

type Row struct {
	Quest       string
	ConfigName  string
	ClassName   string
	MainVar     string
	EntryType   string
	Variable    string
	Value       string
	FlagRange   string
	Description string
}

type LookupEntry struct {
	Quest      string
	ConfigName string
	MainVar    string
}

type VarBranch struct {
	Variable    string
	Value       int
	Op          string
	Description string
}

type MainStep struct {
	Index       int
	Description string
	Branches    []VarBranch
}

type QuestData struct {
	ClassName    string
	FriendlyName string
	ConfigName   string
	MainVar      string
	Steps        []MainStep

	Sections    []string
	Skills      []SkillReq
	Combat      []CombatReq
	QuestPoints int
	Experience  []XPReward
	Unlocks     []string
}

func main() {
	name := flag.String("name", "", "quest display name (bare template mode)")
	configName := flag.String("configName", "", "quest config name (bare template mode)")
	lookupPath := flag.String("lookup", "", "path to "+lookupFileName+" (default: working dir, then next to the executable)")
	outFlag := flag.String("out", filepath.Join("..", "quests"), "quests output directory (each quest gets its own subdirectory)")
	wiki := flag.Bool("wiki", false, "fetch the wiki quick guide and pre-fill sections, skill requirements, combat and rewards")
	wikiOverride := flag.String("wikiURL", "", "quick guide URL to use instead of the one derived from the quest name")
	flag.Usage = func() {
		fmt.Fprintf(os.Stderr, "usage:\n")
		fmt.Fprintf(os.Stderr, "  go run main.go [flags] <input.csv> [outdir]    generate quests from a csv\n")
		fmt.Fprintf(os.Stderr, "  go run main.go [flags] -name \"Cook's Assistant\"  generate a bare template\n")
		fmt.Fprintf(os.Stderr, "  go run main.go [flags] -configName COOKS_ASSISTANT\n")
		fmt.Fprintf(os.Stderr, "  add -wiki to pre-fill sections, skills, combat and rewards from the quick guide\n\n")
		flag.PrintDefaults()
	}
	flag.Parse()

	args := flag.Args()
	inPath := ""
	outDir := *outFlag
	if len(args) >= 1 {
		inPath = args[0]
	}
	if len(args) >= 2 {
		outDir = args[1]
	}

	tmpl, err := template.New("lua").Parse(tmplText)
	if err != nil {
		fmt.Fprintln(os.Stderr, "parse template:", err)
		os.Exit(1)
	}

	if inPath == "" {
		data, err := buildBare(*name, *configName, *lookupPath)
		if err != nil {
			fmt.Fprintln(os.Stderr, err)
			flag.Usage()
			os.Exit(1)
		}

		if err := os.MkdirAll(outDir, 0o755); err != nil {
			fmt.Fprintln(os.Stderr, "mkdir:", err)
			os.Exit(1)
		}

		if *wiki {
			applyWiki(&data, *wikiOverride)
		}

		questName := slug(data.FriendlyName)
		outPath := filepath.Join(outDir, questName, questName+".lua")
		if err := writeLua(tmpl, outPath, data); err != nil {
			fmt.Fprintf(os.Stderr, "write %s: %v\n", outPath, err)
			os.Exit(1)
		}
		fmt.Println("wrote", outPath)
		return
	}

	rows, err := readRows(inPath)
	if err != nil {
		fmt.Fprintln(os.Stderr, "read csv:", err)
		os.Exit(1)
	}

	if err := os.MkdirAll(outDir, 0o755); err != nil {
		fmt.Fprintln(os.Stderr, "mkdir:", err)
		os.Exit(1)
	}

	for configName, questRows := range groupByName(rows) {
		data := buildQuest(questRows)
		if *wiki {
			applyWiki(&data, *wikiOverride)
		}

		outPath := filepath.Join(outDir, configName, configName+".lua")
		if err := writeLua(tmpl, outPath, data); err != nil {
			fmt.Fprintf(os.Stderr, "write %s: %v\n", outPath, err)
			os.Exit(1)
		}
	}
}

func buildBare(name, configName, lookupPath string) (QuestData, error) {
	name = strings.TrimSpace(name)
	configName = strings.TrimSpace(configName)

	if name == "" && configName == "" {
		return QuestData{}, fmt.Errorf("no input csv given: pass -name and/or -configName")
	}

	entries, err := readLookup(lookupPath)
	if err != nil && (name == "" || configName == "") {
		fmt.Fprintf(os.Stderr, "warning: could not read %s: %v\n", lookupFileName, err)
	}

	mainVar := ""
	if e, ok := findEntry(entries, name, configName); ok {
		if name == "" {
			name = e.Quest
		}
		if configName == "" {
			configName = e.ConfigName
		}
		mainVar = e.MainVar
	} else {
		if configName == "" {
			configName = deriveConfigName(name)
			fmt.Fprintf(os.Stderr, "warning: %q not in %s, derived config name %s\n", name, lookupFileName, configName)
		}
		if name == "" {
			name = deriveName(configName)
			fmt.Fprintf(os.Stderr, "warning: %q not in %s, derived name %q\n", configName, lookupFileName, name)
		}
	}

	return QuestData{
		ClassName:    toClassName(strings.ToLower(configName)),
		FriendlyName: name,
		ConfigName:   strings.ToUpper(configName),
		MainVar:      mainVar,
	}, nil
}

func findEntry(entries []LookupEntry, name, configName string) (LookupEntry, bool) {
	for _, e := range entries {
		if name != "" {
			if strings.EqualFold(e.Quest, name) {
				return e, true
			}
		} else if strings.EqualFold(e.ConfigName, configName) {
			return e, true
		}
	}
	return LookupEntry{}, false
}

func readLookup(explicit string) ([]LookupEntry, error) {
	candidates := []string{explicit}
	if explicit == "" {
		candidates = []string{lookupFileName}
		if exe, err := os.Executable(); err == nil {
			candidates = append(candidates, filepath.Join(filepath.Dir(exe), lookupFileName))
		}
	}

	var f *os.File
	var err error
	for _, c := range candidates {
		if f, err = os.Open(c); err == nil {
			break
		}
	}
	if err != nil {
		return nil, err
	}
	defer f.Close()

	r := csv.NewReader(f)
	r.Comma = ','
	r.TrimLeadingSpace = true
	r.FieldsPerRecord = -1

	records, err := r.ReadAll()
	if err != nil {
		return nil, err
	}

	entries := make([]LookupEntry, 0, len(records))
	for _, rec := range records {
		if len(rec) < 2 {
			continue
		}
		e := LookupEntry{
			Quest:      strings.TrimSpace(rec[0]),
			ConfigName: strings.TrimSpace(rec[1]),
		}
		if len(rec) >= 3 {
			e.MainVar = strings.TrimSpace(rec[2])
		}
		entries = append(entries, e)
	}
	return entries, nil
}

func deriveConfigName(name string) string {
	var b strings.Builder
	for _, r := range name {
		switch {
		case unicode.IsLetter(r) || unicode.IsNumber(r):
			b.WriteRune(unicode.ToUpper(r))
		case r == ' ' || r == '-' || r == '_':
			b.WriteRune('_')
		}
	}
	return b.String()
}

func deriveName(configName string) string {
	parts := strings.Split(strings.ToLower(configName), "_")
	out := make([]string, 0, len(parts))
	for _, p := range parts {
		if p == "" {
			continue
		}
		out = append(out, strings.ToUpper(p[:1])+p[1:])
	}
	return strings.Join(out, " ")
}

func readRows(path string) ([]Row, error) {
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()

	r := csv.NewReader(f)
	r.Comma = ';'

	records, err := r.ReadAll()
	if err != nil {
		return nil, err
	}
	if len(records) < 1 {
		return nil, fmt.Errorf("empty csv")
	}

	rows := make([]Row, 0, len(records)-1)
	for _, rec := range records[1:] { // skip header
		if len(rec) < 8 {
			continue
		}
		rows = append(rows, Row{
			Quest:       rec[0],
			ClassName:   toClassName(rec[1]),
			ConfigName:  strings.ToUpper(rec[1]),
			MainVar:     rec[2],
			EntryType:   rec[3],
			Variable:    rec[4],
			Value:       rec[5],
			FlagRange:   rec[6],
			Description: rec[7],
		})
	}
	return rows, nil
}

func slug(quest string) string {
	var builder strings.Builder
	for _, r := range quest {
		if unicode.IsLetter(r) || unicode.IsNumber(r) {
			builder.WriteRune(unicode.ToLower(r))
		}
		if r == ' ' {
			builder.WriteRune('-')
		}
	}
	return builder.String()
}

func groupByName(rows []Row) map[string][]Row {
	groups := make(map[string][]Row)
	for _, r := range rows {
		name := slug(r.Quest)
		groups[name] = append(groups[name], r)
	}
	return groups
}

func buildQuest(rows []Row) QuestData {
	q := QuestData{
		FriendlyName: rows[0].Quest,
		ConfigName:   rows[0].ConfigName,
		ClassName:    rows[0].ClassName,
		MainVar:      rows[0].MainVar,
	}

	stepByIdx := make(map[int]*MainStep)
	seenVarForRange := make(map[string]string) 

	for _, r := range rows {
		switch r.EntryType {
		case "Main quest step":
			idx, err := strconv.Atoi(strings.TrimSpace(r.Value))
			if err != nil {
				continue
			}

			if s, ok := stepByIdx[idx]; ok {
				s.Description = r.Description
				continue
			}
			stepByIdx[idx] = &MainStep{Index: idx, Description: r.Description}

		case "Extra var state":
			if r.FlagRange == "" {
				continue
			}
			idx, err := firstInt(r.FlagRange)
			if err != nil {
				fmt.Printf("err in firstInt: %v", err)
				continue
			}
			if v, ok := seenVarForRange[r.FlagRange]; ok && v != r.Variable {
				continue 
			}
			seenVarForRange[r.FlagRange] = r.Variable

			s, ok := stepByIdx[idx]
			if !ok {
				s = &MainStep{Index: idx}
				stepByIdx[idx] = s
			}

			val, op, err := parseValue(r.Value)
			if err != nil {
				continue
			}

			s.Branches = append(s.Branches, VarBranch{
				Variable:    r.Variable,
				Value:       val,
				Op:          op,
				Description: r.Description,
			})
		}
	}

	for _, s := range stepByIdx {
		q.Steps = append(q.Steps, *s)
	}
	sort.Slice(q.Steps, func(i, j int) bool { return q.Steps[i].Index < q.Steps[j].Index })

	return q
}

func firstInt(s string) (int, error) {
	first, _, _ := strings.Cut(s, "-")
	return strconv.Atoi(strings.TrimSpace(first))
}

func parseValue(s string) (int, string, error) {
	parts := strings.SplitN(s, "-", 2)
	if len(parts) == 2 {
		v, err := strconv.Atoi(strings.TrimSpace(parts[1]))
		if err != nil {
			return 0, "", err
		}
		return v, "<=", nil
	}
	v, err := strconv.Atoi(strings.TrimSpace(s))
	if err != nil {
		return 0, "", err
	}
	return v, "<=", nil
}

func toClassName(configName string) string {
	parts := strings.Split(configName, "_")
	var b strings.Builder
	for _, p := range parts {
		if p == "" {
			continue
		}
		b.WriteString(strings.ToUpper(p[:1]))
		b.WriteString(p[1:])
	}
	return b.String()
}

func writeLua(tmpl *template.Template, path string, data QuestData) error {
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		return err
	}

	out, err := os.Create(path)
	if err != nil {
		return err
	}
	defer out.Close()

	return tmpl.Execute(out, data)
}
