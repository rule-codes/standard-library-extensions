import Standard_Library_Extensions
import Testing

@Suite
struct `Swift.Array.Sections Tests` {
    private let rows = [("Milk", "Home"), ("Report", "Work"), ("Bread", "Home"), ("Invoice", "Work")]

    @Test
    func `sections stand in the order their names first appear`() {
        let sections = [String].Sections<String>(sectioned: rows)
        #expect(sections.names == ["Home", "Work"])
        #expect(sections.map(\.id) == ["Home", "Work"])
        #expect(sections.elements == ["Milk", "Report", "Bread", "Invoice"])
        #expect(sections.map { Array($0) } == [["Milk", "Bread"], ["Report", "Invoice"]])
    }

    @Test
    func `a section is found by its name`() {
        let sections = [String].Sections<String>(sectioned: rows)
        #expect(sections[sectionName: "Work"].map { Array($0) } == ["Report", "Invoice"])
        #expect(sections.index(ofSectionNamed: "Work") == 1)
        #expect(sections.contains(sectionName: "Home"))
        #expect(!sections.contains(sectionName: "Health"))
        #expect(sections[sectionName: "Health"] == nil)
    }

    @Test
    func `one named run is one section, and no elements make none`() {
        let one = [Int].Sections<String>(elements: [1, 2], sectionName: "All")
        #expect(one.names == ["All"])
        #expect(one.map { Array($0) } == [[1, 2]])
        #expect(one[sectionName: "All"].map { Array($0) } == [1, 2])
        #expect(one.index(ofSectionNamed: "All") == 0)
        #expect(!one.contains(sectionName: "None"))
        #expect(one == [Int].Sections<String>(sectioned: [(1, "All"), (2, "All")]))
        #expect([Int].Sections<String>(elements: [], sectionName: "All").isEmpty)
        #expect([Int].Sections<String>().isEmpty)
    }

    @Test
    func `a second name after a run of the first keeps the run's elements`() {
        let sections = [Int].Sections<String>(sectioned: [(1, "a"), (2, "a"), (3, "b"), (4, "a"), (5, "c")])
        #expect(sections.names == ["a", "b", "c"])
        #expect(sections.map { Array($0) } == [[1, 2, 4], [3], [5]])
        #expect(sections.index(ofSectionNamed: "a") == 0)
        #expect(sections.index(ofSectionNamed: "c") == 2)
    }

    @Test
    func `equality compares each section by name and elements`() {
        let sections = [String].Sections<String>(sectioned: rows)
        #expect(sections == [String].Sections<String>(sectioned: rows))
        #expect(sections != [String].Sections<String>(sectioned: rows.reversed()))
    }

    @Test
    func `the place after the last section, or after its last element, is no place`() async {
        await #expect(processExitsWith: .failure) {
            _ = [Int].Sections<String>(sectioned: [(1, "a"), (2, "b")])[2]
        }
        await #expect(processExitsWith: .failure) {
            _ = [Int].Sections<String>(sectioned: [(1, "a"), (2, "b")])[0][1]
        }
    }
}
