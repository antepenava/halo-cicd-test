-- liquibase formatted sql
-- changeset HALODB:1764246572693 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_adr_reaction_field_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_adr_reaction_field_delete_log.sql:null:f70670d4c2b13438c79aba19b119fb0c38c40815:create

grant delete on halodb.vw_adr_reaction_field_delete_log to halo;

grant insert on halodb.vw_adr_reaction_field_delete_log to halo;

grant select on halodb.vw_adr_reaction_field_delete_log to halo with grant option;

grant select on halodb.vw_adr_reaction_field_delete_log to interface_datamart with grant option;

grant update on halodb.vw_adr_reaction_field_delete_log to halo;

