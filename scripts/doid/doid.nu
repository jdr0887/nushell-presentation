#!/usr/bin/nu

http get 'https://raw.githubusercontent.com/DiseaseOntology/HumanDiseaseOntology/main/src/ontology/doid.json' |
    get graphs.0.nodes |
    where {|x| $x.meta?.deprecated? != true and ($x.id | str starts-with "http://purl.obolibrary.org/obo/DOID_") and ($x | columns | any {|y| $y == "lbl" })} |
    each {|x|
        let doid_curie = $"DOID:($x.id | split row "_" | get 1 )";
        $"($doid_curie)\t($x.lbl)"
    } |
    save --force "nu_labels"