comment on column halodb.idf_formulation.dosage_form_en is
    'Dosage form name in English';

comment on column halodb.idf_formulation.dosage_form_kanji is
    'Dosage form name in Japanese Kanji.';

comment on column halodb.idf_formulation.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_formulation.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_formulation.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

comment on column halodb.idf_formulation.usage_classification is
    'Maps to column "USAGE_CLASSIFICATION_1" in IDF Drug Dictionary, bearing values 1, 4, 6, 8, or null.';


-- sqlcl_snapshot {"hash":"3193999ab5cca6878e6317909c4e0a075b7530d9","type":"COMMENT","name":"idf_formulation","schemaName":"halodb","sxml":""}