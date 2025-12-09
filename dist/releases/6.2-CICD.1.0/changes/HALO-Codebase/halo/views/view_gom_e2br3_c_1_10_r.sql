-- liquibase formatted sql
-- changeset HALO:1764329050989 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_c_1_10_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_c_1_10_r.sql:null:1b5fe064a59eaa6a1bf0dc256387209d96e285a4:create

create or replace force editionable view halo.view_gom_e2br3_c_1_10_r (
    master_id,
    c_1_10_r,
    id,
    revision
) as
    select
        master_id,
        c_1_10_r,
        id,
        revision
    from
        gom_e2br3_c_1_10_r;

