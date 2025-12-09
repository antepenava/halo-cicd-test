-- liquibase formatted sql
-- changeset HALO:1764329051268 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_c_4_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_c_4_r.sql:null:05366b18769197c3e6b1cf1aba5d99de2c54c5e0:create

create or replace force editionable view halo.view_gom_e2br3_c_4_r (
    master_id,
    c_4_r_1,
    c_4_r_2,
    id,
    revision
) as
    select
        master_id,
        c_4_r_1,
        c_4_r_2,
        id,
        revision
    from
        gom_e2br3_c_4_r;

