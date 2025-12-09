create or replace force editionable view interface_datamart.vw_idf_formulation (
    idf_formulation_id,
    usage_classification,
    dosage_form_code,
    dosage_form_kanji,
    dosage_form_en,
    loaded_timestamp,
    last_modified_date,
    source_rowid
) as
    select
        src.idf_formulation_id,
        src.usage_classification,
        src.dosage_form_code,
        src.dosage_form_kanji,
        src.dosage_form_en,
        src.loaded_timestamp,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_idf_formulation src;


-- sqlcl_snapshot {"hash":"512634086cf9c106778a11f93f8e8612cc95cc42","type":"VIEW","name":"VW_IDF_FORMULATION","schemaName":"INTERFACE_DATAMART","sxml":""}