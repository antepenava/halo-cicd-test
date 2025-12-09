-- liquibase formatted sql
-- changeset HALODB:1764329258989 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_cas_sub_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_cas_sub_code_ver_e.sql:null:32d6553cccc9b6db00a763b4e4dfdb988bc205a4:create

create index halodb.idx_whodd_b_link_kr_cas_sub_code_ver_e on
    halodb.whodd_b_link_korea_cas (
        kr_substance_code,
        whodd_b_link_korea_version_id,
        entity_id
    );

