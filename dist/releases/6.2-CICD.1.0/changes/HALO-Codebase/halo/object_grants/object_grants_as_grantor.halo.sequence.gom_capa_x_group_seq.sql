-- liquibase formatted sql
-- changeset HALO:1764324641664 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_capa_x_group_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_capa_x_group_seq.sql:null:18e46f8b1e5a5c53a3ab7638151b1dccd24b1df0:create

grant alter on halo.gom_capa_x_group_seq to halodb;

grant select on halo.gom_capa_x_group_seq to halodb;

-- grant select on halo.gom_capa_x_group_seq to insiferoot;

