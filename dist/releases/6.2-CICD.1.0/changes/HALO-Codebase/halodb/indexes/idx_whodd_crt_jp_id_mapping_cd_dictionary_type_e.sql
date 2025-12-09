-- liquibase formatted sql
-- changeset HALODB:1764329281168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_dictionary_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_dictionary_type_e.sql:null:76fc63d804677a8aa587bdbe3a3015ce8601db13:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_dictionary_type_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        dictionary_type,
        entity_id
    );

