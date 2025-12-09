-- liquibase formatted sql
-- changeset HALO:1764246135957 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_therapy_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_therapy_seq.sql:null:1ae6d046e784a80df876dab786a98b5df45a5a35:create

grant select on halo.gom_therapy_seq to halodb;

