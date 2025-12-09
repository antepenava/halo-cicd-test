-- liquibase formatted sql
-- changeset HALODB:1764329130951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_entid_refid_lv_charval1.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_entid_refid_lv_charval1.sql:null:cf9c58321bbf5a6554d1b0395b64aa1dfbd7112d:create

create index halodb.idx_gom_lv_entid_refid_lv_charval1 on
    halodb.gom_lv (
        lv_charval1
    );

