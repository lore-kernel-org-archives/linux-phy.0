Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C142A606A685
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFPPxDVx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cprzs6hH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rry8rSHADd0x2qREzDidj/iJxY3snjpqDEOL53Fcxak=; b=hFPPxDVx14RcyFhrpnCxdgH+lh
	ji8fSNsDh69QsPyZZdyPt/Uqpwf3SFH7BbxtgiwDTR7t6cxiZFu7Nsb38+gGcV7ZNfRTb2Dk4zZKp
	XM63oaqUFm9izPWWNcs5D446s4Ybfs0QOrp76mlwmOi+mfKOlpCmYoOXDokjDZikds1CF6QVt1mF4
	tAn0oCCKyinjDXGq7T5cbtWeYkh6xXLPLeNqbfM3N92RqeuWuF/IBXiqqPG4nNWhGaYMuYkJphCJS
	CbOB1JqCTApywxclQ/6hf1FudIP754nEm4HMLgReI2y4iVP56Sn3+UGqtsGXFu22rSXsJRMwehKoh
	pwp4vzcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcu-0000000BPHM-2Dmf;
	Tue, 15 Dec 2026 18:51:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcr-0000000BPGK-17xu
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:51:51 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwUhQ1407163
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=; b=KKqyx13JQBxiyq3k
	+ni29G/ZMubruJr9HfsILddBON20ZSYzEwAKM7XRFMVYTNBpwESDrGtr5kK9BtTe
	PIo0+4vSRJKUiQ7vWOHu9yNKWLFk0r0C+cksKNbWg+tT6Im6xBoMqCUhsl+2J/6b
	50ZeW1iIC/c7jyLLGMtx5Wmp3S5qLipGR+eqiBKB6MAoC5MXcS6YvbBfVoulgeKh
	6LIVJtlWaX1YRKkll1Unn2QTIy+jmz/RslL4UNIthh33CEqspBFCuBYzJE/WzGBi
	ybmzOiZasz2xiyTH5C916ie41p2tXexMXDUs/tDBAYttZiuS+v/ItxibFWgwDDM5
	c5HwtQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55fc89a25dcso27100781cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360708; x=1797965508; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=cprzs6hHuhaNArCVDy1Cmw1eEns7uYh1PPhy75xWHkAsXkjlVt8j2pLI/GGQHug/a9
         NPMn/iT2Lno8XTMor2gW2k9iEtkmhVtyJIYzXL1QmtnY6hKg77a6TN5/Qb6Hgp+KCwL/
         oqz1V3CoDLa3kKHi59m39R0hgn0lDPSqEX+AQV8rjfsz9sCIhKhIzTEc+OYAkDRPD0o9
         BNoFGcWZhmctTzQix7S90yOZl/6gyCIcdy0g1bgcSqxFS/fhzg9Cw4JU3/fTFUWl736u
         gdq8PBSYI+46bP06EvCp6BLqW/yy57k9fxTLO9ZA9x/r+LK/xPflLgT9oHMkFjEKYkLF
         7AUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360708; x=1797965508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=Q7l7uftRzzdufdp7uqJ6kQQMBynjNsewn96yXY1mF3eO6grCgHpIaGQWX3+SuxABzu
         Hc19mhj1qVsIO7fllWgjmlGbqnCM3im54Kbw1zNvKED8xnQ2Te3jv8K3+UGUa1EStL5B
         oyq0c0r5FQnmulBZW4VfvYrCAqTKfdAp3zHw/zbigHmDUWiKEUsf4KFSwJqFHZ7cy8cS
         GmHQ0vQNYP9A+7AN79xs4OpS+gdBxikzMZaB5FauSZBgd4EVmkPO0qgZSTbWJAUU4gfF
         vKGpsa5HIIcY2VFa4MAt0G9P9mnfdidbL8VJkGa7J8PPejJwcyFh5TfjSH3yJD37UgB+
         98Xg==
X-Forwarded-Encrypted: i=1; AL+hErFtWiGvxH7/E6XbJUlOlz01TluATBkRk2DZiQal6bxJeCZD4Npot1Zz4m5BVBkLcJ+MHk5YGludbsk=@lists.infradead.org
X-Gm-Message-State: AB4q+uELzXWqJXQWvfjqZXLHP7RGfAPQUl/YkFnxzsgAHZFALFsGJws+
	XaSrVo3PsWjJQVwr6SKxY+oBIiSlcUM1n9MRQ5U9BB9FbCgyK5TZoCYcVr2GsRTUjXXsEh3AXPq
	qboYurznNS4LeGVpytIm3ixU8Y1hNRdes7wM54rTsgbQdwZXCdZ3Uf3dvAZmEYign9PtG
X-Gm-Gg: AZFdTZdhDzN1ChHRFWVPa5pCqdaAvHKD0eFjKuFffmvt/8o0EM4X38VqRYE6mf5pTyS
	lxYwLn29pjte6djTUGGCXV2NzCyH+bMNEtEqCStZoDPy7NtpaTyDSL2KBR8/jsxWZsRnILaju0v
	1k0XY/AeBdAoZ0zkv2s90aUzAE5B0/ZM+P82EgZStZTAmiUzoPp4jEd0+X+kh2fTmfXaAX7XTCh
	jMyzF+cE/4qen/SR1qqZexk+kgWWJc7UdAXilZNy8TL8BUUpktCQ+1X3jJACkaomgmlTVBJpdzK
	LVLyzbMCn06shXYqIGjOUC4VL9g5mAW828PwtsGmIBgHFWF5w67TMUhRpsIsi623d5/GGzmcq67
	IIRH4gDkr81D6qHqvu2+EkYWon9dXH3YGaEoNzw8pDTsz/yvv+eJBp6ddE993P+JwZd6bV/7WxN
	LHoIFI6SAkWqddLXTSHN+33ywNtkzc6lxnsuLqDPoLUmKZOItvI7RnZv+X+ES9XNnFiCsEdhOv
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58702541cf.9.1797360707733;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58701741cf.9.1797360707089;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:38 +0200
Subject: [PATCH v2 1/8] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9q8NGWQK6ii0/t9zqZL3aclWNrTWoQOecacK7QQMB1A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7JYEBF3HzPcWGnXYJfkOjF0ge15tztwoMi
 q5EArQISaWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1ehTB/43sGn0DyQ5uF4Qh/vU07MAMCq6CKTYUSEGCUAiMtHSCUj5TXDBXVeB81Gf1Z3EuvfX1id
 tdLOlfZJ+ecTu2zX6trHpkgRsPgLix6ypAO3LwaYSlm1cKyK99oe5GaUNBwXM1T0VgndXSLl9an
 02BoqzPTzwC1jFznHUp88tERNfxQG/lQ8UIszq1vg5Zlx0I8sRbvXunj8VxCumy5OeuCeGuocKW
 oUgq6T3bjQw6lmqsGMOETjwnluu6EI+VEirfBtAZIRqjBjJx0rJZ3DaX17nIygN0hX1e/V7nI+M
 qHV5cgM1Iz/umrx8iCz0OjD51teTSUXcfG38cwEtgpYPG96/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8jfpb7/r+it4
 Wozdvb65GNIoTtqDcEd9C+uHEmxVyZQgWUiUs8S8b6sPDlycRPNRfy3Ym5l+6y/WGrfTb6AcZJA
 SRk3dvnZSYrGCEP4hWV6lgK6QvJgGzHoKTnzR8GgiSVV+xj3ZQXEi28JaiZJPpB3SIuQrqChGKs
 CE8bb9vYZe3DchUmk7wKM8QDnDb0+kJGnTsuSnNDSjsN7qIi8V88xmpqiWtvb6emuPRrM9DYr1Y
 lEn29O0QHxubMrmjn6/3T7bGmzFL/oM+g0ihtDxZuOceT1MT+XShSK8KfNLGpfZyRg+Wa2xTeCE
 Bx5YZuWgYZ52eExmt9maoIPrx/4LroYF/9cTl9M55L3R8/SXX70w5/Sc6vaO5EoYW1ZzcH5TaBI
 D4E5KJrzv/aVdVgyejLo7zA2D0d0hXiOjLUpCAev04DPvolq/OMCFH7rVfsmVbTDHiOeDShH4Op
 9IHaIf02C2V2Q0/Rfvw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c44 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ajVk9B4GSH7WaVlF-OgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX6CimHaNXHrYn
 1Tq53sw3HT8UG3PRgRnpinhoxHaIxLJpNhJdGEu0RSMEVz0bddnV10D9aT48tJQsBECBoSzIlLj
 wQUDCcxt2/wgtp27nCRuMu2HqBS7l2Y=
X-Proofpoint-ORIG-GUID: -Kdc7gLJF3G6bD9iPxWO1sx_PeiovBI4
X-Proofpoint-GUID: -Kdc7gLJF3G6bD9iPxWO1sx_PeiovBI4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105149_637338_1DA237AD 
X-CRM114-Status: GOOD (  14.73  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml | 1 +
 Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
index a9aff442824c..d9178b265268 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
@@ -161,5 +161,6 @@ examples:
 
         hsic-state {
             pins = "hsic_data", "hsic_strobe";
+            function = "hsic_ctl";
         };
     };
diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
index aec72e8c0621..e10aff02be89 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
@@ -95,7 +95,7 @@ $defs:
           properties:
             pins:
               items:
-                pattern: "^gpio"
+                pattern: "^(gpio|hsic)"
         then:
           required:
             - function

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
