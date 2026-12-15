Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E562D606A32D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 12:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wMoFd0iS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1UZLX+f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUXiKps8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nvGRks8fulmT5KrfeHTmYkqCcOYJnzxpVoNjO7gW/kI=; b=wMoFd0iStqRswYURd7eWO0cgOw
	ObrQwKxTfsvzrZXNIbomUT/aw806zSorOuvXbJeHDOvG9hTpl/w4LgwsilBUP31h2I5lrUvJhbTCl
	q2A6M9BX9bUok8R3WsFSraSVaFvZ94xorTfBpyTc65ZG4N2KB8v2MZsPmOI+vPz4ZUP7sBLiS1S2V
	qusgdfsgGfmN1yAh+h2c0lRv1bhYtcZMHS94O9BluYhU5h3LDsEMNX73L1A7wuOF1EF6HLpd0+zr8
	Yu9K/h7hQmwlyCKD6XqVRx+hVxnlkyr51EgQ+y5AZZyw+/5qgXAo2nKTZFQPxrcGvyPLLLgO2HhGi
	QGu+Fkqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRfH-0000000AUCw-288p;
	Tue, 15 Dec 2026 12:29:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRfF-0000000AUCY-2VaQ
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 12:29:54 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF95j8K4125761
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:29:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l5NQOFP5qYLLB4Nqx6KelFZG
	N1a5n1h9Jgko1fhQvVI=; b=A1UZLX+f8KVbYzb7Uq182o1WQk17w6/ozF4mo4pu
	Fxqy7R6KId1EKGkOk2FdIaN/+xQFG8t3hR7bpiIWGnLl6VerupkMx00w0hJ7WNhG
	v6F2RtI4+IHzZwD0DDujkCoOUQsqe8xgOSL7SPyoUhywYJED7hVpnxB1Mj3A3u+p
	9Fl9BpMdyW2Db+/P+1n5wXJw7dKiROqVq/7H6wjlw+M7V8u0JbphmV35z3vb0wa4
	BG1gtIoktkFBFS0uTmk7gu7FrzTHfE9yyFojXnylz4jeCyVd8lSRieAsnAAZ1KPp
	akPWXHFKmohWRHBior4rTtrld9g0AqRAaqV1l+8w+JrKWw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2t1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:29:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54af6c38092so7629491cf.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 04:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337791; x=1797942591; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
        b=NUXiKps8Q5BTH2qovYY74ezZx0Dv8ovfqdz3Vo3ixOV6bQMOiCnWpLhcjmXLEqFcXm
         1utlLch2RDFiANeEY/hodLkOGQhfk+WmNz3Hxix8A13wmxMSH1g9W8lJzRrwkTzE5U7d
         c9RZgvztddEgOq2hyTqdgfvFS1QelY7rsn1VWkJFmtoq2TlctxXEAV5GN7NrWca3k7u/
         wl1y4tTMc0iy9fYbcCCYCRrXmij0J9I811Hz4znOMAw8VGBX9x1913Xns3noKduhwLBq
         VafTBNxlemrK7xoxJpwwHaET73PVrd8iu5hSt/IWTkyxrijl+eyGEICSQ/vCVQdlb5eQ
         kV8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337791; x=1797942591;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
        b=doVF2AYIh4WqGD4p3iWFXPtoRc8mhdoXikjkaswidE11OrVZf3XAYJWuxHlKWodbZx
         Iiziz50slhqJF5mP6xRDPzN1ErWAqObY22JbX++LTgcCalj+z4azGMO3YUnEQFUhG+dk
         EpIlrN5YDqYXGTAWAtlSf05Rmf0CqK0IQq/ZRvqUNNE20Oh1NEmXM5MDxu0/og+q0hCV
         b/Ue1Gyv3o61r+tHPO7/VlSaxQtzwTpnv1xlg+iIrGciACnVm3NfSs9EfaFjePAFrkl0
         e4lN5+rPe/D/frOF9gIQ0qRsCaGW+Bm4uacdzgW1omEhWg0jBZNWG25rNycQMBBjopag
         Fwcg==
X-Forwarded-Encrypted: i=1; AL+hErEfNrUVcseoEK341sv+hOSNRbpO+AYs/+/zKpE1/2GcDKzHoHdLP5cN4Tn9U02gnEaGTIklfcel8JY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHq8lnVUnuvho1D5aJyIUB3fjEZNbJF25sC9iyDGNtQAUnpmSKT
	skhWyED5ZDVwInbw7vlUFTMshgL5E5wHjOIXrE2rFP+uWdepgOu6PGO+dg28JSyuquuhUGDBqkv
	jxeFrTkBrR3dyoSiXeOsWUCmmL1sjrIcWns4Ii56PvP5i2YtDu34iMuvsTRK/alYiIdYM
X-Gm-Gg: AZFdTZd8ZjGfiCWmCrcvo0nWfKp7DVKxf6FBJV/t0FACtfrVSJ/TQrkmYePC0U8oQCu
	G3s0gncDztp2h6kD0rmB8nK3Ox50E8DE6VeZPkHXFouzEEox73NW4lMFW1IsquwI6OnEdije1ge
	eXEkWr6j0D9c4ltyV62BKuOvq3letXAFBmF5pM9T0BnHx/MfsbuNY6fmHQwpzWkGtGYy8ujGWsJ
	t5E/vF1pKKh8Ou+oYv7OMPd6ZnXuetdgydMqQMsiJP57zcwF1wABisEbsFmPEQI7yGTXpvwGR6E
	2rDC9nWpZVKK6nVHSYdz9+FLtcebvQaxsO3KhifIc3Rw+WQMQPdBXHue/5fSYB4KcriJ0oeerds
	VRfAh9obwZbD7HfqbHmwrZ8umr5FxktkVmLfLOjARegbkfq7aSTke5HV34viwLrtk2RI4NwN/bw
	==
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr138825031cf.52.1797337791135;
        Tue, 15 Dec 2026 04:29:51 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr138824621cf.52.1797337790452;
        Tue, 15 Dec 2026 04:29:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm68620895e9.0.2026.12.15.04.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:29:49 -0800 (PST)
Date: Tue, 15 Dec 2026 14:29:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tapas Rana <tapas.rana@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS
 power state
Message-ID: <zib7lnrpjafilasjnzjobv3pvqjxiglvoseoo7s6jtxjkganzo@kxbqeulm3w3u>
References: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2132c0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XvTTbcG2mKdhg7I4BuYA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: ddT8IOVdrz7URDvqvF7n8BPRfJg7VDty
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3ZzMZQ3RlT9Y
 VUOKmRaHWag0n54ABHFirq7pRwkTwEdNpAH22qhDjUAj5YNMIdsw3GhGlgNjy1NVE3Sv07+M7us
 RDbn3aEp7ufom33T6MVPa3c1i/Ih0Rpl9vwKr1t1mm7RNoOTixW2Dtsf5ittBhOghVZ2isKDsOl
 OltcTdGn+15wtyCbX5w/zAduJUafRcPRQmfNRwhlKhvYzphnD4WZlXPLhD2+SO2gRsCadJscR5P
 vmW3eCEOo1lODdzWYHJ8yXY9X7PEoP0yiRcCbYUWh8Vu9QN42Tq+8kPDKn4knYc6ZltKRydP1yb
 m7TM45obiTicwxdUa/dzKpRXYIiUo88Dmci8xHBKf1H9bsBt8l+T2RVm4m+YWBLNDr0N/EjqRqI
 lux5/J2nK9sexviqjsoSU6OI6UqsFgu0ox/Q1uEXwXSEAb2tDYB9LojhH+f8yeRbEzIJt68c5F5
 OuySx+poL8P1EPrPXdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX5F4oOU8oHVE+
 89TEx6Gvv7s6aChNFh2FfWuDoHWf+mYAnEloPUX1bA9Q7RbrgsVnKxyQP/pXQNCvvZOc5dOd6RG
 /cRfxX4PYR2DYcECw2fAzRfsT8rFW74=
X-Proofpoint-ORIG-GUID: ddT8IOVdrz7URDvqvF7n8BPRfJg7VDty
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_042953_644196_F2BB0F40 
X-CRM114-Status: GOOD (  12.61  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-11 11:38:24, Tapas Rana wrote:
> Two registers in the glymur USB3/DP combo PHY init tables are left at
> their power-on-reset (POR) values, which differ from the characterized
> targets. Program both so the PHY runs at its validated operating point.
> 
> QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
> trim. POR is 0x20; the characterized trim is 0x0a. At POR the
> charge-pump/VCO bias runs well above target, shifting Kvco and
> charge-pump balance off the characterized point and degrading PLL lock
> margin and jitter across PVT corners.
> 
> QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
> sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
> shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
> instead of the always-on analog supplies. Without them the PHY forgoes
> the lane-LDO power optimization and loses the margin downstream blocks
> expect in those sub-states.
> 
> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
> Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
