-- liquibase formatted sql
-- changeset HALODB:1764329131763 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_refid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_refid.sql:null:c550f819627be463504da08939818bcf40b6823c:create

create index halodb.idx_gom_lv_refid on
    halodb.gom_lv (
        lv_refid
    );

