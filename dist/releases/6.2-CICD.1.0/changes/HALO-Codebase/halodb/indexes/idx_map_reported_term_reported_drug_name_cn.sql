-- liquibase formatted sql
-- changeset HALODB:1764329172330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_reported_drug_name_cn.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_reported_drug_name_cn.sql:null:60f1503824afd4a38335dd5493ad8c492c4eaa38:create

create index halodb.idx_map_reported_term_reported_drug_name_cn on
    halodb.map_reported_term (
        reported_drug_name_cn
    );

