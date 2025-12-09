-- liquibase formatted sql
-- changeset HALO:1764324644203 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_orgentities_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_orgentities_seq.sql:null:8367be3a6e854037f604ab8139d543ee7b312b9a:create

grant alter on halo.gom_orgentities_seq to halodb;

grant select on halo.gom_orgentities_seq to halodb;

-- grant select on halo.gom_orgentities_seq to insiferoot;

