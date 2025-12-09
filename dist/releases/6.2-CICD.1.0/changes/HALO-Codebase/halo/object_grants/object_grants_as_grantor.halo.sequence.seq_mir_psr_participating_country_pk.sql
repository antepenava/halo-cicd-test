-- liquibase formatted sql
-- changeset HALO:1764324661774 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_psr_participating_country_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_psr_participating_country_pk.sql:null:a54379e01f6511f8768f349cb97a2e784a17e0a2:create

grant alter on halo.seq_mir_psr_participating_country_pk to halodb;

grant select on halo.seq_mir_psr_participating_country_pk to halodb;

-- grant select on halo.seq_mir_psr_participating_country_pk to insiferoot;

