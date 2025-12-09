-- liquibase formatted sql
-- changeset HALODB:1764246574283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_burn_links.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_burn_links.sql:null:481e4c1c32bd183f303dc8461ee0595debcb62ca:create

grant delete on halodb.vw_gom_burn_links to halo;

grant insert on halodb.vw_gom_burn_links to halo;

grant select on halodb.vw_gom_burn_links to halo with grant option;

grant select on halodb.vw_gom_burn_links to interface_datamart with grant option;

grant update on halodb.vw_gom_burn_links to halo;

