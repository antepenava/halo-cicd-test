-- liquibase formatted sql
-- changeset HALODB:1764246589702 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_map_icsr_substance_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_map_icsr_substance_term.sql:null:a5bcc102c03c82d0f66a747bbc9e1a272f990edc:create

grant delete on halodb.vw_map_icsr_substance_term to halo;

grant insert on halodb.vw_map_icsr_substance_term to halo;

grant select on halodb.vw_map_icsr_substance_term to halo with grant option;

grant select on halodb.vw_map_icsr_substance_term to interface_datamart with grant option;

grant update on halodb.vw_map_icsr_substance_term to halo;

