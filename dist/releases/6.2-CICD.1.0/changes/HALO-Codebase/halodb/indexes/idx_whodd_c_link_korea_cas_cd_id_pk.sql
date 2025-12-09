-- liquibase formatted sql
-- changeset HALODB:1764329266755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_cd_id_pk.sql:null:3b412a0aaff001c29de613ad522b9089f47d933a:create

create unique index halodb.idx_whodd_c_link_korea_cas_cd_id_pk on
    halodb.whodd_c_link_korea_cas_cd (
        whodd_c_link_korea_cas_cd_id
    );

