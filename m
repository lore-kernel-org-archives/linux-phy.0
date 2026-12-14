Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E843D606A327
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 15:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LOcEMACv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/izVQYE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2mm6YPy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u7kF0uBi+HZ7wD907Mel3Hq52uMu7lhMuLnULbPPevo=; b=LOcEMACvSOWX1GNzoNLF0riC4M
	irC0dhZRx8C3pGohOPjsn1Fbgz1lX7hNCQ+dwi14WQGqd/bfJlcRxdEkKe+Uxe0VMmN1z3JbCWcJB
	0sMp92W8H/ng5nB4jtPW/O3IjW7f5LQ66b419YKjTC36zWnOLYiGBe/2Y5o9hjrwfsi+jd6vYAfZV
	Nn+4sHLJ4VWptgarg39LdXPJ9B7JMNdVwMYDaI6dUXTWvlIDGERNbWihodv2IoQ1EXahMWz/K20Vs
	55dlXjlZnteD4LIJhzTOg41aVIK/5QTgVqg4lXNHB7mO8AB35DrGcbB0rNJk+fSMemSIwtWAeBnqE
	kCnvt6AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Dy-000000086EI-1BX7;
	Mon, 14 Dec 2026 15:44:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Du-000000086D6-2YK8
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 15:44:23 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjsNZ1411983
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 15:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=; b=V/izVQYEeEwctE93
	1eYfSefYobR/rP10N2OzK82uqL5C8ETtQNB3U01LmMsCiItOjCq6XeloH7icVAl7
	BwiudL0cYavRlg/XvauHDi6h+LhDgdrZmnBJ47QZAneiyr4+O7AI5xj0PhvuqauN
	+z313gXslnii05fMZ7twwm9xgszqdofGq8wuHfIVDcplcE2GrXwQaAGgoYeXNwQj
	AwM0FVTTaq+pogcBeTJIYlHYW1WLRRyvix5NvdTTXIZnsxDBwukj2G0tXQQMSWXM
	7GBNrhhNjyMPznE2fwC/dLqWZZvcp8XQf5m7z5LRQoCxQo/mw5lHXqVBwle/iZfb
	ZeHATA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs26x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 15:44:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so2768031cf.0
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 07:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263061; x=1797867861; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
        b=M2mm6YPyByBlsDCxsrXrVtF5v2pyUAWxy3rFA8FU7VrHax3ZzZv9R6KubkqShmus1g
         pNDxK9wDPX6HJTeE2jDmtV5ClOxFAsdE2oICkKrdWMbsZFuDSNeqkZ9fyWrjfzhHKaxM
         qd6z7h0n+jMnaItk1ipW2i20FjVF4hTPzgnARNAquxCxDj6u94npaR1dxxnfW4dz7Kyx
         v1h6g43i4y86xO1Jhr7TJv+RmzmoB3Rwn6yrdLrVeHOlGCw/Cf8/UVErIwkHx157QmiE
         9130SBQMs8zeew8fL7MLbQkrynCLfyO5ad0LdqbecgDegwLOQPeu8H93poqlcuQxZKza
         Z+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263061; x=1797867861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
        b=t2HagXD7EX/jTDClTK/sugckHdTU70RM3VQmK+bYl+j6ZxQsEpR53zrazvZKrntp73
         7uFclbxlpfJo+xHPMM2YWWql+bOxGspGB2ooKoL1QmR9Jpo1ANPsu6Vw4N9B/Ommr2Lj
         bFHRdtiEKZLb87FhxZVwY+hmY9LZjcD+uydBLpug15CvGr0/UHvH8KPKQhP7MSDrUBg0
         jIWLIzcAX3juOGhQr0k00WOVnOLpXxLzDLkLB6vvX5eA0vcwEll2lXX2IGB23w6IlBgq
         vjpz2PNLlO2ZhTsBoWQVfn2BPoZJpUppebLaHVzL7ZIunN+DpcJ0xwsH096rmsim8YA1
         AXVw==
X-Forwarded-Encrypted: i=1; AL+hErH7sXXuzjzgFCx0JJiE2ZDC5LQLDvt49OjzN/6XAx0mi7bQ8kx+8W+398SHc1p/n6n76UYKALb9ARQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z/ulOCIL5/aTfnwDWg8P5ifRw/J7HYbKyRvXnRaoV3I1yDEKvLu
	6y8DBZkBQb106edtHGtrXPEnqoQ8ayIAWbsywJ85TRJpTDhLwR7sAdbqT3D3pmoH52/5eJxTM9g
	Wa14vBxF8IV1N8G1+XjYE72Om8egthU8h6y9/LjtL6PhYSClcWewAvWzR9F8c7YvrKHIm
X-Gm-Gg: AZFdTZdY1ysCNfTLyPdI+GJaDDXXzuF78dmwEadAlh5d5LtErDZaVlzIh5j3lXZtv9N
	mbVIDb2aMlZX9/emrDRTdAMQY0YTjqTBYS739wMOCj4NKUgwGcmQEA1hEafBlljG0DKSs+zAbSf
	5Pfe5zBmPzHk+Kl2msLAk9V1xJG7xcz/2qAgnX4YABhVpUy88QtlkDmHJGb6MsXJ0qUBbjssIko
	PNNJGwd2RSqQ1HMuFSYmvVUpmYLUHVCM4dOBsxjvHM3Rx/CRyIVIoBC9UsppQYjpXmP9AoGHElF
	g/pFnF7NJmw+rgZwec783hBr3ry3li8ucG4ow6b+KJl7LjWhti6zRH4Qu3supCTZ2rGQ+VGFqPR
	vnNlzKOQCVSYClKjahY6WfYJMnRpNNi/wVL6PC//jIcTWQ2ChmJilrqm/yMO+1Vp3uovxPw9Csj
	7zpB+tFBJS+tVrNIDMvpv91mv+Fq82qCD+IZRHLMCi5q5nDOMQl7wt7w0erIWzROQHvyVYi1+al
	Q==
X-Received: by 2002:a05:622a:345:b0:536:18c0:ab9c with SMTP id d75a77b69052e-5602c205791mr6781911cf.43.1797263061114;
        Mon, 14 Dec 2026 07:44:21 -0800 (PST)
X-Received: by 2002:a05:622a:345:b0:536:18c0:ab9c with SMTP id d75a77b69052e-5602c205791mr6781381cf.43.1797263060616;
        Mon, 14 Dec 2026 07:44:20 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:14 +0100
Subject: [PATCH 1/2] dt-bindings: phy: qcom,snps-eusb2-phy: document the
 Seca eUSB2 PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-seca-usb-phy-v1-1-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1523;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qJ0ULc4ipSW3JqWnepccOBbEFZDWxVLr4imoxlilxoo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QVaCFrRcsFDlNInsw6TAzFAH/LDtobDSF/
 CgmFsjfhjiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w/kRD/4muA/I1sP9t2WVirpry6JM0ZiHXxFZg/ejh9nn7si7ujMpnxYHenFo+sJjqO3YaGCBsQY
 SXOB0ScYXoDG6g5fi83CCKdD7f9+V9RjczL5QlCwygK8+gbb1J6vRA8ef8eEG3sJYJsjlEJIHi4
 sbG8AwzS15CO1Vi8H9aTabU3irDrZTi6IK5MQdIAp/InyxaRQ7hQf7pMEQvQEmtiQgwCfwSjyit
 p6YOG20bj/sxg9JQASS4cNRCnp4taa0aNrc9U3UNITHbC72OcbrJ7IqHzA7XWbXG9HG96BOXb86
 lsxWwlMgs9Ppqe6h7dzEgPXJqfpKGwupMTZ666o5XAfMPkmmn9uR7KfzJU5a+SoNUAAcKz7wDxG
 P1iil+zwKPNPIvCOOiDygGjleo//Ikom9/Zj0QvaSPH+Fph3cBbcCA5UlAaes8nUEZgMdFCQqWq
 644B79s4pD5wl5VsdygYA4ov9NKPOuZP2D7Ss+PtRR8etcTaLmOH+gzt+mWZ+7RpSGvpZDPXN+Z
 vkKvpiMj0C4rajNC+si5zd5eEErkkXQGC1ky5gyEG7WwNGTXCWxdzPzda1kcKdOeOee5TZBUmK/
 kDRG4brrcTBN/kCDeGDmCcNWPiAtw5507Q66r68DrM80KB+ZOiIwE8DRG5zGzWltMTJmjOiP2NO
 NyYStR5QL3lGc2w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX+aGYyw6f4K1y
 HmZCBzKeKL6RUOWt5banSiy5hupIG+EgeuGwMQBAiVBN6t81v4AFQib1+d8c6JBCI6o2Q9cfOvz
 inNlu+OW5GFgu5NUoo4nngohKVKYF8ExVssDfiUYEwZHZYBW1YQpw7ikN3YmvOh6OSkAn+u0gf5
 DzHc+zG9dq6/oyEHnQHwDAk37XNJQfGrJKwPtXmB91DZ+s00GeIN5kE1gCjMrzB6Yt1EX1rtdE5
 LN0bPND1ybo7qHrX/HnEj7lU54kzFq5xqDDOi5kZhzbhamxRseeBwDJAajd05RY1JZKebl/diPw
 /HUbNHMosc6Wj72y1qIYZXLVqp9nx4ycbP0IKiaEqD69gKkmoi/74TdVf0Y3KI/heNE1HnSSq0e
 2+PICUXiiSfTYy3wRirZC2JisrdsHNpMOjT/HkADXsl7+3tQLeQ3gDD5Yu1Rn59GnYoqp9bbdDr
 vwWiIW1RGqDXuiIraqg==
X-Proofpoint-GUID: LKXGyj1ddMl9iVciO4MyYE4fjpo1dMwP
X-Proofpoint-ORIG-GUID: LKXGyj1ddMl9iVciO4MyYE4fjpo1dMwP
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200ed6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=QVTCv0efmJ1lPhStAVQA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX6zA327UCqK8O
 oQS272ft4zD/cEx1m5iKIHTCCaOCmMzYYEBSWsTIWjqXnvRtaLqdw09KNK/+0GosiWgxA/Y0Uf8
 x+nhX+ZURlgaQjCHtgYrmvrZv8pqJFU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_074422_661508_A4E9DDEB 
X-CRM114-Status: GOOD (  11.86  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the eUSB2 PHY on Seca. It's compatible with the one on SM8550.

Like on Nord, Seca has three eUSB2 PHYs but only two QUSB2PHY block
resets: the HS-only USB20 tile is reset through the controller's own
USB20_PRIM_BCR, so its PHY has no reset to describe.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
index 931cd0e7d297ec06ae0a1b8e7189d669072b661e..9a028dcc15b8e7a2a1c910d3d8d2076702ef9b66 100644
--- a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
@@ -22,6 +22,7 @@ properties:
               - qcom,nord-snps-eusb2-phy
               - qcom,sar2130p-snps-eusb2-phy
               - qcom,sdx75-snps-eusb2-phy
+              - qcom,seca-snps-eusb2-phy
               - qcom,sm8650-snps-eusb2-phy
               - qcom,x1e80100-snps-eusb2-phy
           - const: qcom,sm8550-snps-eusb2-phy
@@ -72,7 +73,9 @@ allOf:
         properties:
           compatible:
             contains:
-              const: qcom,nord-snps-eusb2-phy
+              enum:
+                - qcom,nord-snps-eusb2-phy
+                - qcom,seca-snps-eusb2-phy
     then:
       required:
         - resets

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
