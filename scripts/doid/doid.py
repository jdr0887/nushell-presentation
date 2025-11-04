#!/usr/bin/python3

import urllib.request
import json

if __name__ == "__main__":
    with urllib.request.urlopen('https://raw.githubusercontent.com/DiseaseOntology/HumanDiseaseOntology/main/src/ontology/doid.json') as response:
        html = response.read().decode('utf-8')
        j = json.loads(html)
        with open("python_labels",'w') as labels:
            for entry in j['graphs'][0]['nodes']:
                if ('meta' in entry) and ('deprecated' in entry['meta']) and (entry['meta']['deprecated'] == True):
                    continue
                doid_id = entry['id']
                if not doid_id.startswith('http://purl.obolibrary.org/obo/DOID_'):
                    continue
                doid_curie = f'DOID:{doid_id.split("_")[-1]}'
                if 'lbl' in entry:
                    label = entry['lbl']
                    labels.write(f'{doid_curie}\t{label}\n')

