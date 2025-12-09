-- liquibase formatted sql
-- changeset HALO:1764246137955 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gmdn_ct_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gmdn_ct_pk.sql:null:ed9bbac2855fbc6c77aecf21cd045227a2fe25ea:create

grant select on halo.seq_gmdn_ct_pk to halodb;

