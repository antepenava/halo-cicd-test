-- liquibase formatted sql
-- changeset HALODB:1764329290114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\mv_whodd_crt_jp_atc.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/mv_whodd_crt_jp_atc.sql:null:817c2e180084c05a026e3be7c03cb72ef73e510a:create

create materialized view halodb.mv_whodd_crt_jp_atc (
    drug_code,
    atc_code,
    atc_text,
    official,
    official_description,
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
        drug_code,
		atc_code,
		atc_text,
		official,
		official_description,
		language_code,
		last_modified_date,
		entity_id,
        rownum as seq_num
    from
        whodd_crt_jp_atc wca;

