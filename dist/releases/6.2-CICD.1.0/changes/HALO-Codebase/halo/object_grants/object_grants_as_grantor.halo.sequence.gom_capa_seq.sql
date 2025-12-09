-- liquibase formatted sql
-- changeset HALO:1764324641622 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_capa_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_capa_seq.sql:null:7b175a219090749f279dc350d4b7c3194fa0b217:create

grant alter on halo.gom_capa_seq to halodb;

grant select on halo.gom_capa_seq to halodb;

-- grant select on halo.gom_capa_seq to insiferoot;

