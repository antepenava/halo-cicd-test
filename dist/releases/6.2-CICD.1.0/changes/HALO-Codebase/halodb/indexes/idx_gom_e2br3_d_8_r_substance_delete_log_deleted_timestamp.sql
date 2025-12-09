-- liquibase formatted sql
-- changeset HALODB:1764329121297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_substance_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_substance_delete_log_deleted_timestamp.sql:null:b43733bd62e973c774217be95f953f9aa281be81:create

create index halodb.idx_gom_e2br3_d_8_r_substance_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_8_r_substance_delete_log (
        deleted_timestamp
    );

