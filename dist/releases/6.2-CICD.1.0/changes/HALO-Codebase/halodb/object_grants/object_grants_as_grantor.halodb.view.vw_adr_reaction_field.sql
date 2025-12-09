-- liquibase formatted sql
-- changeset HALODB:1764246572657 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_adr_reaction_field.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_adr_reaction_field.sql:null:273d3bc6d4bbd4e3466e53e37f9a940b92adba76:create

grant delete on halodb.vw_adr_reaction_field to halo;

grant insert on halodb.vw_adr_reaction_field to halo;

grant select on halodb.vw_adr_reaction_field to halo with grant option;

grant select on halodb.vw_adr_reaction_field to interface_datamart with grant option;

grant update on halodb.vw_adr_reaction_field to halo;

