package main

import (
	_ "embed"
	"encoding/csv"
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

// Row = CSV row
type Row struct {
	Quest       string
	ConfigName  string
	ClassName string
	MainVar     string
	EntryType   string
	Variable    string
	Value       string
	FlagRange   string
	Description string
}

// VarBranch is a conditional branch (extra var state)
type VarBranch struct {
	Variable    string
	Value       int
	Op          string
	Description string
}

// MainStep is one entry in the quest's step array.
type MainStep struct {
	Index       int
	Description string
	Branches    []VarBranch
}

type QuestData struct {
	ClassName    string
	FriendlyName string
	ConfigName   string
	Steps        []MainStep
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "usage: go run main.go <input.csv> [outdir]")
		os.Exit(1)
	}

	inPath := os.Args[1]
	outDir := "."
	if len(os.Args) >= 3 {
		outDir = os.Args[2]
	}

	rows, err := readRows(inPath)
	if err != nil {
		fmt.Fprintln(os.Stderr, "read csv:", err)
		os.Exit(1)
	}

	tmpl, err := template.New("lua").Parse(tmplText)
	if err != nil {
		fmt.Fprintln(os.Stderr, "parse template:", err)
		os.Exit(1)
	}

	if err := os.MkdirAll(outDir, 0o755); err != nil {
		fmt.Fprintln(os.Stderr, "mkdir:", err)
		os.Exit(1)
	}

	for configName, questRows := range groupByName(rows) {
		data := buildQuest(questRows)

		outPath := filepath.Join(outDir, configName+".lua")
		if err := writeLua(tmpl, outPath, data); err != nil {
			fmt.Fprintf(os.Stderr, "write %s: %v\n", outPath, err)
			os.Exit(1)
		}
	}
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
			ClassName: toClassName(rec[1]),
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

func groupByName(rows []Row) map[string][]Row {
	groups := make(map[string][]Row)
	for _, r := range rows {
		var builder strings.Builder
		for _, r := range r.Quest {
			if unicode.IsLetter(r) || unicode.IsNumber(r) {
				builder.WriteRune(unicode.ToLower(r))
			}
			if r == ' ' {
				builder.WriteRune('-')
			}
		}
		name := builder.String()
		groups[name] = append(groups[name], r)
	}
	return groups
}

func buildQuest(rows []Row) QuestData {
	q := QuestData{
		FriendlyName: rows[0].Quest,
		ConfigName:   rows[0].ConfigName,
		ClassName:    rows[0].ClassName,
	}

	stepByIdx := make(map[int]*MainStep)
	seenVarForRange := make(map[string]string) // flag-range -> first Variable seen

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
				continue // only the first Variable seen per range is kept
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

// firstInt returns the first integer in a possibly-ranged string like "15-20".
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

// toClassName converts "broken_home" -> "BrokenHome".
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
	out, err := os.Create(path)
	if err != nil {
		return err
	}
	defer out.Close()

	return tmpl.Execute(out, data)
}
