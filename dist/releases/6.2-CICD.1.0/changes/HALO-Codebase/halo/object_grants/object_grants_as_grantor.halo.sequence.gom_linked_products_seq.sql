-- liquibase formatted sql
-- changeset HALO:1764246133835 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_linked_products_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_linked_products_seq.sql:null:61ae24b251583aa96ce031bb4b64fb2a263d0daf:create

grant select on halo.gom_linked_products_seq to halodb;

