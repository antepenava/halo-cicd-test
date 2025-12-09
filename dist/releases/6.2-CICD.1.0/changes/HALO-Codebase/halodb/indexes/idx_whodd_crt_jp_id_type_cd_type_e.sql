-- liquibase formatted sql
-- changeset HALODB:1764329282365 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_cd_type_e.sql:null:1523544684b73f7af7dcfae129725dbde8870eaf:create

create index halodb.idx_whodd_crt_jp_id_type_cd_type_e on
    halodb.whodd_crt_jp_id_type_cd (
        cd_type,
        entity_id
    );

