-- liquibase formatted sql
-- changeset HALODB:1764329282302 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_cd_lmd_e.sql:null:562acafdb756c111cd98dcd1ea6610bf0808701c:create

create index halodb.idx_whodd_crt_jp_id_type_cd_lmd_e on
    halodb.whodd_crt_jp_id_type_cd (
        last_modified_date,
        entity_id
    );

