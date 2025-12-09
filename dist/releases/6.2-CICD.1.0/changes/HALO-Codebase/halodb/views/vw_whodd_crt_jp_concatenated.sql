-- liquibase formatted sql
-- changeset HALODB:1764329946971 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_crt_jp_concatenated.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_crt_jp_concatenated.sql:null:718da59ad350a1c6e6ec78edcfa78aed7da3141c:create

create or replace force editionable view halodb.vw_whodd_crt_jp_concatenated (
    whodd_crt_jp_version_id,
    whodd_crt_jp_id_mapping_id,
    whodd_crt_jp_generic_names_id,
    whodd_crt_jp_atc_id,
    drug_code,
    idf_code,
    dictionary_type,
    generic_name,
    atc_code,
    atc_text,
    official,
    official_description,
    language_code,
    last_modified_date
) as
    select /*+ LEADING(M) */
        m.whodd_crt_jp_version_id,
        m.whodd_crt_jp_id_mapping_id,
        gn.whodd_crt_jp_generic_names_id,
        a.whodd_crt_jp_atc_id,
        m.id_1 as drug_code,
        m.id_2 as idf_code,
        m.dictionary_type,
        gn.generic_name,
        a.atc_code,
        a.atc_text,
        a.official,
        a.official_description,
        m.language_code,
        m.last_modified_date
    from
             halodb.whodd_crt_jp_id_mapping m
        join halodb.whodd_crt_jp_generic_names gn on ( ( m.id_1 = gn.drug_code )
                                                       and ( m.whodd_crt_jp_version_id = gn.whodd_crt_jp_version_id )
                                                       and ( m.language_code = gn.language_code )
                                                       and ( m.entity_id = gn.entity_id ) )
        join halodb.whodd_crt_jp_atc           a on ( ( m.id_1 = a.drug_code )
                                            and ( m.whodd_crt_jp_version_id = a.whodd_crt_jp_version_id )
                                            and ( m.language_code = a.language_code )
                                            and ( m.entity_id = a.entity_id ) )
    where
        m.entity_id = 1
        or m.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

