Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928B9606A333
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cby5ClFt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ph+t9ZYs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oArmdNQz;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=at0LmZQi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sXAK9yKTWelAHJjfbokgjMRWsPoZ4fvNb0mBIY2X9oc=; b=cby5ClFtzJt+UE6Z8ZyYps/clC
	tbeSPLCIyWfKxF1diLn2gAv5OkFhtOqa6FIp5Rc1vsotZMh3fQpq0nn4D0HwP/iW/96oOZTzl9pJp
	HG5RNLJeYJmYwvfR1mMLYUTXGJxpIVl8Iy4hqd7JLSkdsINExN2mFipJr72Bba+fYeb0iom7r4nzo
	f5TA7wn1v6O+8hDq/LnqZNOHYIcDiNfh88qWh2sPicL5H1GWdGzmjU+ZZnepnQ0PUqy84WfcjZGep
	fjX73owc70osODsCGRlK/ebnaaDTDdsLd++0EV5xZtKf+rT6NFx6UKvhXDpEGJH+0JPE5MTTpv+5y
	lmNULLvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8P-0000000AyDm-08Pa;
	Wed, 02 Dec 2026 10:00:21 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8N-0000000AyB3-0xM2
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:00:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=; b=ph+t9ZYsylgQkvNJ5sCnuj+4lb
	ocmOQBkvimq9lhk9RD6r1YU6uPV1kzpdBisKKKVBhI/fPG0Gx2f1a1tcKNmZMNxyXx2W52XVY7xKw
	W1nSIaOEVJMCF/2UUf+yjtAxgUTd1FskMnBmhqd0MYAtAYxGFp0OZC+GLrXKC/T1sVHPBs6WRSVdd
	2D2nqN7uufHxODjYFUyPg1/acxZulJeVdDXyeChIyRtrk2nf8nYIEWjkQ74+qY/jWdx2u5wW9EagX
	9MlqbteQST+BOw8PUfhENxrIEhmi31g9I+TT9s/IddyTw8TwhIZL6E03aQMJm6LxNq26MVV+jHXpE
	liz1eMQA==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8J-000000069dS-1mSf
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:17 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pKXM3193147
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=; b=oArmdNQzroqwcN1m
	wXvbQQ3gKoOtkDWV1NIK/rQn9MMIx/6xqmKxJryqV9o9gvr5DT4WICS52CE7n01v
	g+bV7DPZJ7ORVdXme1zDtuQta3AdmWCGmeL/rPJtVE+1kWz2edJTzb4zqoiDD+cT
	i38r6jqEyCaWKJjRJJVwNqVj2RQ6e8/DBDbQepfehnS5AU4lqlYy403QnK7F2QxF
	5xe6vgCAdyvbacF7S7HR3br85rTxF5OOkdE4lGxP+9CxscWn//prGn7CljC+3+13
	vhJcQubQbrDpo/YfhaASYMulUxpJuVKOjcFHp+EphKbpMDfrq6ddYTawwHXy3PMg
	nGF4QQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m930mg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:10 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386ad819860so10082818eec.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205610; x=1796810410; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
        b=at0LmZQiIy19YHdb3FwpnVMOecxLCrZwQ0R5O0aizNya5ZrhhIr2jhTFfDLKGXwH21
         GePvioWGMnSSEM3icaKBfDIo0vrR/cjwZ6IKlgujvoJsFbNIOixHwbo10MSsqb4fdvVg
         1ixQJYeB7yCL5b28P/dl4ksn61IgqvZkfN3oM8B1svUnzY0OVF9d5XGq9F+2qzhl3Zz3
         bGXVXybxBSoZZzLd/Y8iOGxLjZWh9Qwy0jUNdmM1BDomGyXxFqHoBAv9lcVqL/qsUcgV
         RLgQkGgNs6zo0vr2HsvrWtQZol4+/gBrYy3lmvrYirptyr8fLQZ/1JUvm/RDIkEfbu/X
         cWiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205610; x=1796810410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
        b=zZ9pptO7H760YI/zKR2tloBvt9MCdbqFx1uqWAHrV2ltiUOM0yeMY1vR0byJUWyKT8
         Y4D5nr9G6+0QPnoEbw5XUXGQ8IJNtcXCle0m24QTWFC7YNaHoYEkkOU+mKNk5cE3lK+o
         BhnMso+yM16MMF8qjh1mqiHvqt9yaaCFvrYFD7UIGYbaRNOfxW8TQfitNplO2qfCtQz3
         2ELLVv0qCQGRT693ChtHJrQ8aMv09WlqN7QTOMB5z8ErUmsReA3Y7Vwjs5YpwY7cRReS
         +UeaXF8T4WbTu+qYUzcQXZgaVD7M3iBJDuocbKj4kT6XRX6NH1ljyhv/lUndGIFWC8TK
         vP5A==
X-Forwarded-Encrypted: i=1; AL+hErH0yZMEx/bpBV2S6z5U1ney9OXwNsCr44I5Likeo1Y0AXDyGvnFK3314HP/AvFbTnNBRbkYQ2dVLOc=@lists.infradead.org
X-Gm-Message-State: APuU4Z85/MdzkPDBtbNwVly+OMBXn9vda8rHBK0wiVuCDJ0IpKfnWvvi
	oAuXaySNqG4P03bMRwBSqXUyDJIUzXqx1StiKDPOBLxg2u8EYZS9StvU++sZTZTvKbVAvKNnFgZ
	Q9YLU+K1XsBJkLb9Si7kZwA7k9VwZikZJxyiEeM3de396fDyz2rhbxg7ivtuybJIAA5+q
X-Gm-Gg: AZFdTZdYdFRxh5ZIHMwfBPSzvliuuay/RBbMQnN18Bd4SciyupsUFmYqqx36Yzut/zV
	kdRbXezWNecBS8wxJNO77iWMSrkMWfMlr3J1hEr7Fgu/DmwYexVytAoQZHD4dbzlRXqI9KZWlyt
	z4CJxus/bBvEzFCUAMOJNLLHVD9U4D31qMTWFxVq8myXAo5DYZzgeRswIXp37Yzrj4bTk0lNQZv
	KzGwj4mIQbt+DVP2r/2KxvbpLkncH6C7B/UQ8DKKONtkU0A+rVYlEnG3Ra01MX5mVgmOMkViefG
	yIW45ERk+L1QFThfyk+LMe+W3akLCcs0LlXT7pPdc5l/9m15zvZt4NXdMr+kw+W3xAaa7jqjio3
	/JufXaIo017XmY4NQnSacxjKvQt8Ek/4JyJmON2V1EGt+Yg69Pb4JRrSKivyrd2oLVvjfPSlTbn
	kLfpIvfQXkS/Dpc9iHF5I=
X-Received: by 2002:a05:693c:41d2:20b0:386:ebc5:4747 with SMTP id 5a478bee46e88-386ebc547e4mr17856401eec.11.1796205609528;
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
X-Received: by 2002:a05:693c:41d2:20b0:386:ebc5:4747 with SMTP id 5a478bee46e88-386ebc547e4mr17856360eec.11.1796205608990;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:03 -0800
Subject: [PATCH v5 1/3] dt-bindings: phy: sc8280xp-qmp-pcie: Add
 vdda-refgen supply for Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-phyrefgen_1202-v5-1-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=1801;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=b92G5NczVP+u6lrMXts0b8MbJ4fUEmJ5769gnZJqg/U=;
 b=d5FJxZ77xvZlbF6929IwoG0VoJXD+HUJ6heUCoVwRv7rgSI5I5gB5vD3n4NCVCt7mrJFkk6hf
 /LAbOSJ30xdD+nliS+dxj7o2+nwquB7+IhJBddOi9JamZP4/qMM5w9A
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3RHTPClNmKyK
 GU5AfKv8nwBCUxM1lo9wpbC3QQrZVX09h44XkZkdzfEWZnazS0TvujHSQfGb1tfnq6YSC7TMjWd
 4UpXxrg5ju2r2xVWvZLItB/jE4rtP5CJaS+wT4gHzgfTZD1V1t/ai9pDGmPdyC/Nl8EJkKg0Sxk
 S2KGVekf1mjgMua/qfhH3GTcoNGTs/9cbHriI4vWo6cdAmGHPptecnm4J6VS33EOdQSPXYRQvCY
 GNCzbMPhvnTM23Gdx2Osp7/WUUJCFQl5qL2yWMxiisNghuH3B6sETnpL9pjowqDil3zbM7oGSoK
 L69S7MqwYA/322N4knElE8+CUUx+eWRAYupn5cMU42ovdfDqXj+cqqAOcDda6EewbxPMqOUbpw4
 OmTiaWM7KjKmd5XOS2rEUxmWn1p1eqZhCuP2eHM/DRZUppTqr33QdY6iEziPGAmVN0J5aKcDNEt
 yDVfdJjNJzzIb9yqvCg==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fec2a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=neprlRFrkYi1VxbfstQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4QSFMwgPAKdi
 M5R3+bYhWLDLUDy10xXagtuwe4rpR93RLrx92lz0aEjt0896kMb4RIb+rpOkXasC8vWV2EiJ/0i
 9XpPltoYIg8e1CkDlUkBOGIibsGjQFs=
X-Proofpoint-ORIG-GUID: HJ6l2KJ9-W1zcJyX5gDPedYxmlDtqo3U
X-Proofpoint-GUID: HJ6l2KJ9-W1zcJyX5gDPedYxmlDtqo3U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100015_776085_B28B4968 
X-CRM114-Status: GOOD (  10.11  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCIe QMP PHYs require a stable reference voltage provided by REFGEN,
which in turn requires two separate LDOs to operate. Without these
supplies, the PCIe PHY cannot work properly.

Add vdda-refgen0p9-supply and vdda-refgen1p2-supply properties. Mark them
as required for the Glymur PCIe QMP PHYs for now, even though it breaks
ABI; other platforms having the same requirement can be added later.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml         | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
index c0a3e1f160ad..f827abaf22ef 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
@@ -104,6 +104,10 @@ properties:
 
   vdda-qref-supply: true
 
+  vdda-refgen0p9-supply: true
+
+  vdda-refgen1p2-supply: true
+
   qcom,4ln-config-sel:
     description: PCIe 4-lane configuration
     $ref: /schemas/types.yaml#/definitions/phandle-array
@@ -280,6 +284,18 @@ allOf:
         "#clock-cells":
           const: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,glymur-qmp-gen4x2-pcie-phy
+              - qcom,glymur-qmp-gen5x4-pcie-phy
+    then:
+      required:
+        - vdda-refgen0p9-supply
+        - vdda-refgen1p2-supply
+
 examples:
   - |
     #include <dt-bindings/clock/qcom,gcc-sc8280xp.h>

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
