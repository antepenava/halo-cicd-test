-- liquibase formatted sql
-- changeset HALO:1764324641578 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_burn_links_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_burn_links_seq.sql:null:e00e333f75f82c4099d83f524da188c0bebea478:create

grant alter on halo.gom_burn_links_seq to halodb;

grant select on halo.gom_burn_links_seq to halodb;

-- grant select on halo.gom_burn_links_seq to insiferoot;

