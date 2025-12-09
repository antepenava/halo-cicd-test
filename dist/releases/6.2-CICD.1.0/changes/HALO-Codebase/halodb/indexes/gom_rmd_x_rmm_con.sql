-- liquibase formatted sql
-- changeset HALODB:1764329098568 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_rmd_x_rmm_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_rmd_x_rmm_con.sql:null:0db3a8fa885dcdadd0eef8dd2ef936d2f33a26c6:create

create unique index halodb.gom_rmd_x_rmm_con on
    halodb.gom_rmd_x_rmm (
        rxr_rmdid,
        rxr_rmmid,
        rmd_revision,
        entity_id
    );

