#!/usr/bin/nu

let data = open example-1.csv
let fiction_added = $data | insert fiction { aichat provide very short fiction based on input }
let description_added = $data | insert description { $in.hobbies | aichat provide very short one paragraph description of the hobby }
