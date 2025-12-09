create index halodb.idx_gom_rms_x_product_last_modified_date on
    halodb.gom_rms_x_product (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"83db5fc97ca588b8747f7ef1a13e8d1771c3c34e","type":"INDEX","name":"IDX_GOM_RMS_X_PRODUCT_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMS_X_PRODUCT_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMS_X_PRODUCT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}