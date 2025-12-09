create index halodb.idx_map_reported_term_reported_drug_name_cn on
    halodb.map_reported_term (
        reported_drug_name_cn
    );


-- sqlcl_snapshot {"hash":"60f1503824afd4a38335dd5493ad8c492c4eaa38","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME_CN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME_CN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REPORTED_DRUG_NAME_CN</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}