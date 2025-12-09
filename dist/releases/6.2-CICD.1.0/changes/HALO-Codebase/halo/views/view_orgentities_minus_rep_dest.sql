-- liquibase formatted sql
-- changeset HALO:1764329058026 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_orgentities_minus_rep_dest.sql
-- sqlcl_snapshot src/database/halo/views/view_orgentities_minus_rep_dest.sql:null:101baadf52f1ae6dc39cedbec61aa1c15167b753:create

create or replace force editionable view halo.view_orgentities_minus_rep_dest (
    orgentity,
    orgentity_id
) as
    select
        orgentity,
        orgentity_id
    from
        view_orgentities
    where
        nvl(rep_destination, 0) = 0;

