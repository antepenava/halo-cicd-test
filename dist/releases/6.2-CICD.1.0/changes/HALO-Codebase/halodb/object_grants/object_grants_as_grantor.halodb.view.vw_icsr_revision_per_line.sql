-- liquibase formatted sql
-- changeset HALODB:1764246586626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_icsr_revision_per_line.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_icsr_revision_per_line.sql:null:8641516725e1d2008d99280fc3fb4448cda1565a:create

grant delete on halodb.vw_icsr_revision_per_line to halo;

grant insert on halodb.vw_icsr_revision_per_line to halo;

grant select on halodb.vw_icsr_revision_per_line to halo with grant option;

grant select on halodb.vw_icsr_revision_per_line to interface_datamart with grant option;

grant update on halodb.vw_icsr_revision_per_line to halo;

