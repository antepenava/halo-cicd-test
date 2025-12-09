create index halodb.idx_gmdn_ct_level on
    halodb.gmdn_ct_hierarchy (
        gmdn_level
    );


-- sqlcl_snapshot {"hash":"54f12fd6574be48f4b8bab5490c80eed110f276f","type":"INDEX","name":"IDX_GMDN_CT_LEVEL","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_CT_LEVEL</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_CT_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GMDN_LEVEL</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}