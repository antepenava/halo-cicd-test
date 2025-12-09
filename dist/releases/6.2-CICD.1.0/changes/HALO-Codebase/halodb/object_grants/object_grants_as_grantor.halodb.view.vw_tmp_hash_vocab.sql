-- liquibase formatted sql
-- changeset HALODB:1764246600756 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_tmp_hash_vocab.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_tmp_hash_vocab.sql:null:8b70ffe7390fb5f0787cb2d60ec2d3abb5b98546:create

grant delete on halodb.vw_tmp_hash_vocab to halo;

grant insert on halodb.vw_tmp_hash_vocab to halo;

grant select on halodb.vw_tmp_hash_vocab to halo with grant option;

grant select on halodb.vw_tmp_hash_vocab to interface_datamart with grant option;

grant update on halodb.vw_tmp_hash_vocab to halo;

