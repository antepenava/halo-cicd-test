-- liquibase formatted sql
-- changeset HALODB:1764246573980 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_agreements.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_agreements.sql:null:d71856484984e431f6c5587029324953f0e53542:create

grant delete on halodb.vw_gom_agreements to halo;

grant insert on halodb.vw_gom_agreements to halo;

grant select on halodb.vw_gom_agreements to halo with grant option;

grant select on halodb.vw_gom_agreements to interface_datamart with grant option;

grant update on halodb.vw_gom_agreements to halo;

