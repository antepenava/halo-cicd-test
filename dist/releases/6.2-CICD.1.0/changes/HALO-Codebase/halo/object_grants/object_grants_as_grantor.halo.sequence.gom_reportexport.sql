-- liquibase formatted sql
-- changeset HALO:1764324644963 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_reportexport.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_reportexport.sql:null:8d758f992ac520dec9d86ef9816cf75ce0784612:create

grant alter on halo.gom_reportexport to halodb;

grant select on halo.gom_reportexport to halodb;

-- grant select on halo.gom_reportexport to insiferoot;

