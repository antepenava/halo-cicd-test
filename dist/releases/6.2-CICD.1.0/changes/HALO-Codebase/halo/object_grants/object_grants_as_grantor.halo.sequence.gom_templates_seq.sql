-- liquibase formatted sql
-- changeset HALO:1764324645847 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_templates_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_templates_seq.sql:null:1bf9eafcf62594c847808b2ac5cc241f9dc6b84f:create

grant alter on halo.gom_templates_seq to halodb;

grant select on halo.gom_templates_seq to halodb;

-- grant select on halo.gom_templates_seq to insiferoot;

