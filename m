Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B53606A332
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AydxImlL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7VAHCzC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YuYWFBonQMyEUeeSzCNmHTdtGNuFVXxtQ/UF9kv0Mxw=; b=AydxImlLKVVMpodv/ueGWAfEju
	skvAmVkTqnQFVGm97z6aIX0U/4WtRw3sC6+cxTa5JS3taBgDdSVlhbMrFiLXamxP/Qt2dI+GbrBNc
	9z+zg1UwOsPGA8IpueuB4Xs1lTTELVLt+qFbMOMkIaEGjeKcqnJ1/BLtjx0F9GTyUT+d9L/xi+3rS
	sGIXosJTNLicWr/1CLJUfxhQKqs6P/EEXwr/2meWMAOnFQ/33Vfexwg1MckQuqCJowYgftM8QTWv3
	T3/XiserC91DpfzfebOm271TqQrhY0rNczx8UaKtEoH7z2JJi5WjxBk1JRoS72yvDZ5R9HKME8WmI
	szRhM17A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMd-00000003tp5-0U4G;
	Sat, 19 Dec 2026 01:36:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMV-00000003tnt-0Nw2
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:58 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0gtQq4194142
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=; b=VlqPCHgJbmoxFzwo
	xNKM72gn5HhuxMjMZgIJd3QIn2ZNT0S9bgZ6gn8DIzj8iIx+/nNi3eDTaBdkRn27
	LdVJDJmeklJq8HVLfAktkJsBOBDuHRgFTSN86MjSBDDTrg3bfe0xhRWiZUWuQmNZ
	QhnDvOJiUwFHuf4rA3EC2xLmQIobKmlOh5DLtFrAwWSwN5nGSZ6uPX8rhXgm8QIQ
	2iAlWMhvVEReoQO2YK3R7KayUISX96KiX17BEH41MjPErvj3c4jmFoFf0ihQK1GP
	3Drw+gVInE4uDqFCoqPzQR6fHq7yIizx+iIoNN9V60SoFFyFbDxHweKOjxIb61Cr
	3hSXhA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer3yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:50 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce412136b8dso477787a12.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644150; x=1798248950; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=T7VAHCzCmYXtY+1pE67eGNCxR668fxCp6HDgybCOsQ/vmSw528Yn9GqSuqo1qVcV5H
         wLulyE4VYFEAGRlsOAnCAM9Xw9RO8omyjHV+qXWsofE4lluFcqGQAWux9uqvqOAttHsz
         LjU2bwrnok5GkjOB1dz6rdGLo1GXAaj557KivXWokmvytEBNZrvUBpYRPzjhS8EU7M41
         MkKRza7YC1b7yzd0u/iL7wfyO2LdeqgbdQBdSiJv53PP3MGDhoNGhaaF+UdTKSqhc+4A
         kqBb1hLuKgcp7hRwh/9SrcvxFdJkWoyoWgc0hgNJF8dBPwu7lNVR7Gh1HIgTf4kAhAKo
         LAMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644150; x=1798248950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=LDlvmHj6UdpuZrppbJ6rrybiYDpcjEKhSbfeVEA5KKfAjx5mFw3bJ38kWojevcQq0v
         zUNLXo+VYr622GBc/oInGu4gfEG8iceyaT4GZ31XrHb9lTbZlARrFLIlOylgytbdZOXS
         3m3BX/0HzsQaUfdVgj6zxlVuFUbdMVls0EtHXvq0xoLtroXsXX0vi3fAD9XZ4kZ4Q1AJ
         nSvzPTigQAdcQOun+sNPpgfgA2viXmFXo8PdtdYwP82mFeZfSmXtffss2pobfppugY+X
         dYd7sRE9fR4rcm+1CUb2VG4LlSaVnbQJKOclIixhurN9QXpljkQNzR/ym0mqV1vDrhiJ
         SjCg==
X-Forwarded-Encrypted: i=1; AL+hErGL2M0aquWIqMltlGUDhrX+59/wZ+5bUtYnjUModyfp3FdH0OofUYW5oP/lfLa4Y8se1TTZ9JYgSzo=@lists.infradead.org
X-Gm-Message-State: AB4q+uHa8pnvsVlAkT5/lgCtcG4OBO1Ln0E2mXcQgUF+mQkDrH7jmoG/
	dbDX1iUXkd6BrpgPM758WrFdGfMerCbkYGq/r6Dsytf2pFOlBMxOeDI/bLAFqrSsyi8soj4TvAu
	RiYtsIHW/xBYpB/uMk+k3bRosjZjD3EUQ6ADIm2itdFGpRbl2/cXgPMSuYAsMKRabRUo1
X-Gm-Gg: AZFdTZcG3RW9bNdflBWs0nxfnuw2TnIJk3P5mNpdxAIc0C52N5/dsZQJrM1J7SnXp1l
	5ZDDEEl99S2sAqGweK/cIz9FIhcAFn5uwdXwKNMl4OBwaBwYNbj8dNqMMTIoZqZQEyfNvk4Sv0P
	x6X0/t69m3+Mpngn3ybDQkcVc0yOdS4HWoNtyeI5DVQ+ej+vKqlMDqoX9WbLvWbScPZdTZxVNy5
	HYP7WIrIL0acrRMqGjktLcIbVHlQOBZQn0EKcZqd62L9hHFbZ2rN2tqY0oJPj0E3rYKFslorOdO
	pSTScQWtjUf+Evb5xJtnAdeSYwIMiPh3+wLWxffoPMLNKPpctlDI516wKgIMSV/n/CaahwR38cN
	4fZcGVLWlFirESx+NmTprPPrNHVK5ZK+PN0UqYuQ3VEMrbsSSStlUWlNZlNJFYN29vaEShiP24R
	Q/p1/c+bLcuwLqxCvFr/I=
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327251637.17.1797644149947;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327226637.17.1797644149443;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:45 +0530
Subject: [PATCH v2 09/13] dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-9-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2688;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=4/FRjVdFxPPmWyB6hDlAiOERHV0+EVw5S6f+7IvxUPo=;
 b=pkbm9g79rd/9KBS5J4IyH+d+yOcU30VWhmplq+aDIezDU+aojVmVshFE80JyX9jOgtmyiPe5U
 ui9vD5NV9dXCz+r1uARgLX6mXupgLubeRsRPKbl/x3YDtm8EQX12iZB
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: GE2yuqCXl_fRUTha13bK-Zcq5P-AKqqs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX2BDfX5fRLy67
 nH0O5HmfqIXJoEank+9FJd/9LR99xbqCgjumay6NHQXG55yEhFdfjJsLa/vJ1OwnnJP5bDbzKpl
 sJKi/OB2gFxPB9GcicW0ZPVpBiUaSw521h+1dMDQLvherzdisqcYVgHLSGQdv9VTQxjx12cg+j8
 uWeaArXwVvjfBdqCJK+Q3NExRqJX/ZHDV9SOmizGxMrp5uzzNZLeB6HpCiUOcwHDkzqMwQGZAxw
 EXpt1P+m6GXklRFuClM2gBuBoBWPL3/J35VfjPoB5mY28m12IKYrUpW1CCcBEIe2Bu+4gvEhXIY
 faYqz5W2hj/flB4v+7ubvQBuVAcePkswfsnowrqVzPqI4TA/VRR1Cs7bgpVKzMHzQwIZBcKzQUA
 4r7ni61U8r4iOQt8g94DDO4JJTEGyMg38fhtbeteSU07nbOB90sU0AZnSCMY9Em4v1CEWJlLcJg
 BZk9BEa1EE2qb7EUVHg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25df76 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=BnhYePjR7n-mAfQZQesA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: GE2yuqCXl_fRUTha13bK-Zcq5P-AKqqs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXxq5Cl8PbUkTC
 jmrJ/dy16cA3z0bxHrYUcSaMEaTJ57gl3hO8zgrT6kCEQXuwPEyd9AGbOnzPiNMHZny/NdzECGe
 7abSSk1sSPeO90BfH+l1N+AEPDHeSK0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173555_804478_18546774 
X-CRM114-Status: GOOD (  10.43  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the qcom,nord-pcie-ep compatible for the PCIe Endpoint controller on
the Qualcomm Nord platform.

Like the other DMA-capable controllers, it has three interrupts, requires
an IOMMU and uses the same five clocks as sa8775p. Nord additionally
exposes a dedicated MSI-X BAR as an eighth "msix" register region, so
permit it to carry seven or eight reg entries while leaving the other
controllers at seven.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      | 38 +++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
index bed9a40b186b..9a6a7f6f7f62 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,nord-pcie-ep
           - qcom,sa8775p-pcie-ep
           - qcom,sar2130p-pcie-ep
           - qcom,sdx55-pcie-ep
@@ -31,6 +32,7 @@ properties:
       - description: Memory region used to map remote RC address space
       - description: BAR memory region
       - description: DMA register space
+      - description: MSI-X BAR memory region
 
   reg-names:
     minItems: 6
@@ -42,6 +44,7 @@ properties:
       - const: addr_space
       - const: mmio
       - const: dma
+      - const: msix
 
   clocks:
     minItems: 5
@@ -185,7 +188,39 @@ allOf:
           minItems: 2
           maxItems: 2
         iommus: false
-    else:
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,nord-pcie-ep
+    then:
+      properties:
+        reg:
+          minItems: 7
+          maxItems: 8
+        reg-names:
+          minItems: 7
+          maxItems: 8
+        interrupts:
+          minItems: 3
+          maxItems: 3
+        interrupt-names:
+          minItems: 3
+          maxItems: 3
+      required:
+        - iommus
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,nord-pcie-ep
+                - qcom,sdx55-pcie-ep
+    then:
       properties:
         reg:
           minItems: 7
@@ -263,6 +298,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,nord-pcie-ep
               - qcom,sa8775p-pcie-ep
     then:
       properties:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
