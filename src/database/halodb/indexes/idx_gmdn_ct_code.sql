create index halodb.idx_gmdn_ct_code on
    halodb.gmdn_ct_hierarchy (
        gmdn_ct_code
    );


-- sqlcl_snapshot {"hash":"8080de6de7b60ac5608a7b04342e879b8e43bdc8","type":"INDEX","name":"IDX_GMDN_CT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_CT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_CT_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GMDN_CT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}