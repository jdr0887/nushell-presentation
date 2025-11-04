#!/usr/bin/nu

let nodes_df = polars open --eager --infer-schema 0 /home/jdr0887/Downloads/primekg/nodes.csv

let drug_features_df = polars open --eager --infer-schema 0 /home/jdr0887/Downloads/primekg/drug_features.csv

let joined_df = $nodes_df | polars join -f $drug_features_df --coalesce-columns node_index node_index

let joined_with_curie = $joined_df | polars with-column ((polars concat-str ":" [(polars col node_source) (polars col node_id)]) | polars as curie)

let node_index_and_curie = $joined_with_curie | polars select node_index curie | polars collect

