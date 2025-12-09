-- liquibase formatted sql
-- changeset HALODB:1764329290235 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\mv_whodd_crt_jp_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/mv_whodd_crt_jp_id_mapping.sql:null:6735e57b66eabdbccaa05e732468cbe9cfc07567:create

create materialized view halodb.mv_whodd_crt_jp_id_mapping (
    id_mapping_type_1,
    id_1,
    id_mapping_type_2,
    id_2,
    dictionary_type,
    language_code,
    last_modified_date,
    entity_id,
    seq_num
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        id_mapping_type_1,
		id_1,
		id_mapping_type_2,
		id_2,
		dictionary_type,
		language_code,
		last_modified_date,
		entity_id,
        rownum as seq_num
    from
        whodd_crt_jp_id_mapping wcm;
