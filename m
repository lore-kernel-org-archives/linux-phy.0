Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47881606A684
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oFoQPLzE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S0fkFckJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HJQqoYuCqt2cc5u0Q4vOrDOQijSfggMhENEs3ws4Ym4=; b=oFoQPLzETWaNebVzuy4lPfpkUx
	jFs3YmjYGot57BPdjfBlB+QW2TZskS3Mc4u5sej3yvTpGhem59sCjGCIslEhrXT4qkF2EnabzEKmd
	yKjMa1OPorm6jmyr8Pqje4W+3YzV7FE8piC2583KEp1X9q9DZxZyu1I/Cw40YZt8hmfDGxhmjaZ6w
	31ZlQ5xtAyXHhrt8IL0jKFn58AVbKYfVDokn/tlb1cddWXB5DwFgXKJvxDrkDs/vK+PNtCpaLXfAP
	TlPBKICogLTB32fbjs/bjcoD9EzOzoRt5gimOmXeDIGmxjjiFXqzPCUjMiAFgKgKzK+4hzV8kMtk8
	IoPswZww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxJ-00000000FNl-42MX;
	Thu, 31 Dec 2026 15:20:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxF-00000000FLu-1lU6
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:20:38 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfeg8907392
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=; b=NTUzSIK9MfRz813x
	NnO/UDz6dZN+YdFeziXH3ClicrJvvqReEZLuGb8u/FqF7Vao17EWXFe76ful0bB1
	1vACCThpp1b36Uzt5BtvBWOBx4D3hdiQutISME51ngrfEmQrHZzBIN0FGgHEC0x7
	exgyLXIeft5rnUwnjFRkUjbs1NEBkiZfR3azqRxfu1HksFboLTGGWphDgAkcNP6r
	sJeVMgNj/Ly1qg8uiqhRMQNx/mtCjmk+7f8pvmtxsckH6/wabG5pIGrECDDHZtKi
	r1TDwy21iZiRXwU1US7JRdYHKXlQICkpv3xbEYMFvUZsjpVqaDB22ZgC3fGwuhQk
	GD+taA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gsn22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so1707127285a.2
        for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 07:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730436; x=1799335236; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=S0fkFckJ+DL8gfK46QLWDsxbJ8WL8PFiFyV2m7ieIFvF7EBwHE15dBv31DYKLVzD/l
         DMd+Ql5xSAB6ODDbLMNr96NQYsQ+JUeVCsMNw6MDHsrI/mWkoBXh9rowjMIucBithwbP
         Pzl4qOOIhxszmUpJT/WoXjpfxNhrEmUEuFf+DniIlQfQeQBuet0V/wmlOuzTeWsE4aa7
         xfEqIxcc8DWEF4/BzhaZnKge7PWufj4NOesB2CuRGqvUIENbPC9myHOTt/v6KkOE2rBC
         3YG12azIPhwrEg9qjBMfFDBsctVGHUCx1UKDC6sp4sdbb73qHlZduuguhubG4nlQwni5
         Cvdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730436; x=1799335236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=k22p7D0+32Q4ROGOV9NdBfL8UczAV5vBDB89Z2qfN80LDkcAhzERLL6EE1LQTpNNFJ
         /52ba2LqYStATWSIPgDPZolxNO7tB3Nlqv9z32sw4X9Ge0su/LL6qpTFsM4ts6vznWQn
         2fgHPglLrHt5Lw9ZeRefqM/gu8+XmEMIxldE6/Qw8BJtPC2CJYOjKaYWqdAfzPEgG301
         Xjmjh1rDm+KBFAlVO02xfo+wQBYsEMsFaqF8IheihZxTXYWVSq0XrUEplRzNYExW3S8J
         u7bPN/TJ4fffcbf/UFcXouNbdjB3HEU/DauFha+rkScTJLPnfOfko5GySCq0/UPtDVCR
         rFnA==
X-Forwarded-Encrypted: i=1; AL+hErGnrizSR386H0lyx7gQPFhuSG/JTzSQhPAHf2Yek6UqMfiJY2O4lmehgyODm+Ay3udkSCuKj+ke30o=@lists.infradead.org
X-Gm-Message-State: AB4q+uG7XRDytW90aljSTdSl0ZjwM/31bhzRB7gZtgLvnZrIWn2gL/0C
	8AZzyLrnVvlCjmvBMy/0hKYXFkHJ2/xaHUp9QjL/vcqC/gbAyqJiXM7OFzLqWdCyiL+UEV3iFlj
	BQKWFV78I3sjcXDYb4AscYfiz3ipsnvfJOYRe7r6czAX3PNnW9IhqToOl6YmeZKj1xdUg
X-Gm-Gg: AZFdTZeJ4kwImuWobTIk1bj/B5CAdF2ggblqKQaEdvWhsN6VjZRH6FoMTCQfXgjvaNs
	2voppVUI/bmRvouL7I/c99H/hdsDsvcap1U4J5rvSWsb/L8/OUvHcIGsmfbMxnmYkjjmFQd5h9Q
	9J9YiDBNQpg52wgRSDI4p7fkz9jsmvQjckr+Q88x+O6VY112rmnvYs/6iJivX/Kl72eCHeTcEK+
	GIUmHIucGv2MXNI/W+eRYSBPJcwktVagkSjE7ktXmZUpi0nmpVqEM2sl70TfIR5VyMOCThYHz5h
	fSr4O4caMfX8NzqdlGi+Sdr8QSpxPUfZli9BqcaT9Qufb7I+33z3APPQ0zr2Mb4Yok2YaRVwxRv
	n+M7/Or51IsOAlVrn1gKjDhVRPr1Uisp+pKjdKuMn0yVYNC6iA36OihtlQa4B29JJhXYlpp26qi
	NhX9e+KzAlmAoScVLSIQOZmLp4On6ZuH9hVDOAcrAuT2PgtHvjBHkK/YeGcPwDSiIhQ86SmfoN
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221255985a.81.1798730435755;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221251485a.81.1798730435298;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:14 +0200
Subject: [PATCH v3 1/7] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-msm8974-usb-hsic-v3-1-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IYOdbg4J5H7BKpMVjr3PGrqi2fv/YItvv1x4YVNBeos=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK4d1cwifO/rl82lYr7z84ncBbBNmtLDbOwB
 1WaiFkJeACJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuAAKCRCLPIo+Aiko
 1XA0B/44fAq+W4csvVEILwUS46CgxajBOIPwp6zS4BrpxsjoGAylb03Y6xZ72G4t81Qqvpzkom6
 DFohz2+Z2c0QhkAYXqsENF93u6xpe9CO5bejQ+VqnjygbvAKzCg6xSf2NvNuY0lyxfX5SBviNmn
 MNVXPrj9DlFZaL066HcGfFQdzBWzz9nEqjxEaW5YNakpEFeQJNlTL9LaGOiI1ChVSwjM+Vah7gN
 bP3PbLXaIuUb5GjWJWR2R4TqVFbOX19mkD//8F08eLhq0AQYcEKmY8j4tOs5cHATKyBrF6mQL/y
 oZovK5f8lzpCo7hBotVh6iz0/U1jEha0cuOLlXb+Zryzzc0n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX4h/afsgRPK+r
 MHExjgbNbWly0MHGJwyZJvLtjzVkWlAPqe3uUDHd/Y0YKQcPOEj/nHKGFdIAmFdu/jw1Le4guO8
 ofCXde/NVN6lFKvdcMfg/w1zj3FvFNw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX+xiZfEoDaKVJ
 btZ3gp8Q44bBvZdPsaxjL7d6uj454dxpql9fpy8o7b1dntuAq8OR63Yw8nlMgPV8U3zVah6dAJr
 X/DC3Rkkv8j/6Uirj/PCGoxR6Z5LJqjrdjL4e3TfC9AXgd8nnxPN7jhutUna8zMWaaXeWjmpt/G
 8qjpJAW3q4TcllOXR1J4+CuPvs8KwNPm0hRI8IaZzFqVpSKhPVtKGyiDMrO3tV0E7gsCzDBEJaa
 FdWV5N7cbYqrSavuZ6CaBM/8/BNWeYabI6APIX/YYR821RCzg+qUQjbXqw06ErVkcYwGJ34/Vev
 UcM9GY4emeIKYxwU8luHXfcRbd7Q9hEyxgmEU8NXN3sV2uTtEakeOxADzeqt+KgzZ8N3KTM0d2A
 ytiz7JnycZvOCQr0HDeVv6ZXS44GHGkpQj01+PwV2RtY/iPtIcgaG4nonfmzWytY+lVQltuhnyQ
 zxDTOVjaMwMavq+vE8A==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3672c5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=lXUui4PtgMoNHtkLDXMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: Ej1h4n6gdn4h-OA3shglp52OYYBR2L80
X-Proofpoint-ORIG-GUID: Ej1h4n6gdn4h-OA3shglp52OYYBR2L80
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_072037_467322_5A3538C6 
X-CRM114-Status: GOOD (  14.56  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fixes: 1b88672e7fd9 ("dt-bindings: pinctrl: qcom,tlmm-common: add common check for function")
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
