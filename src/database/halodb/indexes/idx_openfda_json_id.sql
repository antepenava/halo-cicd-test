create unique index halodb.idx_openfda_json_id on
    halodb.openfda_json (
        id
    );


-- sqlcl_snapshot {"hash":"0caf48ef2c3c03d30de12d159de8ff12ddb2e414","type":"INDEX","name":"IDX_OPENFDA_JSON_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_OPENFDA_JSON_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>OPENFDA_JSON</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}