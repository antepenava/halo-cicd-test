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


-- sqlcl_snapshot {"hash":"6735e57b66eabdbccaa05e732468cbe9cfc07567","type":"MATERIALIZED_VIEW","name":"MV_WHODD_CRT_JP_ID_MAPPING","schemaName":"HALODB","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MV_WHODD_CRT_JP_ID_MAPPING</NAME>\n   <COL_LIST>\n      <COL_LIST_ITEM>\n         <NAME>ID_MAPPING_TYPE_1</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ID_1</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ID_MAPPING_TYPE_2</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ID_2</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>DICTIONARY_TYPE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>LANGUAGE_CODE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>LAST_MODIFIED_DATE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>SEQ_NUM</NAME>\n      </COL_LIST_ITEM>\n   </COL_LIST>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}