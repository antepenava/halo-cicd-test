-- liquibase formatted sql
-- changeset HALO:1764329051062 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_c_1_9_1_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_c_1_9_1_r.sql:null:bdc9f95d42f55789cb3ba696933daadad95bd561:create

create or replace force editionable view halo.view_gom_e2br3_c_1_9_1_r (
    master_id,
    c_1_9_1_r_1,
    c_1_9_1_r_2,
    id,
    revision
) as
    select
        master_id,
        c_1_9_1_r_1,
        c_1_9_1_r_2,
        id,
        revision
    from
        gom_e2br3_c_1_9_1_r;

