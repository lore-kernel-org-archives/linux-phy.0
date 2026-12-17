Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79617606A323
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 14:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0wz1PH3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E98jb+NI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qjehw8oI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XicTRbi5s1BWiVqNH45w23unxhAxeCMPx0jgpHG0ztQ=; b=U0wz1PH3L7kfbCI85HuIYp6ZHH
	nurOnDpZIPhdPaMjvzlY+s4d+oXil/Wih/wpzpBtS1ZzW16K1efzDdQV5Mbvyi2gQeYUkCehzvI2N
	IdO1RcKqSp91WrxQvwX1VfcaQ3OAdfGHEyhINNnRogtHx/vz9FMRpOZcj23qf+yIPCmzrp2cltHXX
	LnXAUuhw8cr+1DtcSV+assaFejfEhOec8C2Ko5sRrlIYLzjOqp0hP4RCqzy6bs+Jm8VgxGkiInXxN
	3EIc/k/hWPbdWk8b5mMS14wrZq6ldwf+rUyUWA6lW7/6Yl1PBAc8umRc7/paZbL5OJ3AM38XMo8Lk
	S/p5cUlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCIK-0000000H0gU-0vIG;
	Thu, 17 Dec 2026 14:17:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCIH-0000000H0g8-1Pr1
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 14:17:18 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQR9t109691
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PX2qfP3GYbqvY2xQuJZ1aB+n
	QzG/a5MyMSZJGs8+k+Q=; b=E98jb+NIM1I37/IDWKKuF9nnlj/T8/yqb7vea8xz
	SonU5sq9pkv16AnCTxkTeGY7VmCmFT+th2HCMAsgcWbsaNFyhFcXBhNMNXTFhfbV
	wRGAD3j1dKw+iBb7LW8+b0FyjpxB96S2xJv8i4yRmhud1MF1XGL8Ic5PWkBbdMjL
	iuGDXfga39A7jAoIFWDLchWsyvc2SGwUvxw+z2ux1OyzcoiVPu2ZJeFfYJ9IJoMi
	eGnFT3tVA4kGMiE6349QP81HpK0wfvNvr7FtpnSFBGHFfA+PaH1Wn1nyP9Ua5ZC3
	jKuOGtWR0KXVW1ujdI9GiSBiopHARTQE+fq7jWKbKanySw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0s8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 14:17:16 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso79101241.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517036; x=1798121836; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
        b=Qjehw8oIW9KWdK/BKx2VeyCGO1BsmmOP7c8MPHOb2igmQy53GU66FQinaVeHi1qQzY
         K7/3iNxe5+4vwjvAC9vG5QTt+SCjOsW02P7XVgQBjltL0SMrs/lMlDsSKs+kb/8EaJDO
         4wODf80LI5xWj/edx4xiuOk3hXujFQPn9uyTC1fVcQe2+5IFYKwF0fi6o0jBS3LYKTKy
         TZ5xZ1Q6qKar4KV8okAesIkfM4Yvhx0lajqPdiCBRk9eTpWNPp4Cff+922+1qQTLwo85
         shVxqTXelst1xE7OZvqFiSzo3Xjxj/KdZKKmQ4REOzYLpJDrRP71RayyGZWaLmCexozI
         fjlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517036; x=1798121836;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PX2qfP3GYbqvY2xQuJZ1aB+nQzG/a5MyMSZJGs8+k+Q=;
        b=wPuvEqea1x7sH4TQ9Z/mUZvilSSjUzhlxVjADkmxpc/fT5k4nOp6mYFAZxinQuTJq8
         5CC3iDCSIeoHDZBWDL68+7uQU/ZO8p/TsH4THqmnT+yAd2ng4W3BBT3gWyxmVmaq9gAu
         qm1jaSqnNrqTQhtIQ/yPyUUlA6WjB2VqMo9F0ojGgTm9Sk9jbxXhMvB5X+IjHBxJXwMG
         ryN6U/9CxcOwUiRxFf3SP74W2IOfNNNAtJOItdAsdu/1Dwk9ESyVn7dgu2eGBzqy0Znu
         GnfcwypSLI1R+GTdSkY8mI9dtNK7sgdblM0hb89xxeQXoU6o1q8LLQUJ/GOZtDdtOryd
         4IiQ==
X-Forwarded-Encrypted: i=1; AL+hErE9DxX7GqCjPgCQCtuIw+ffHNQNTSmJZB85MdxNj2FeqFJOOSQM4kvbKaxw5SpWrewTsGaPBhehBjY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHANyFCDQLoyFyVhTueZOk5+ac0Z1oi+TeWhM9wahDmscnSwIVM
	bo6omx24+n44SA1c0UvRxIlxedR5pKkN9IAlQJ8PsW4tv8lRYUV360n7VlVZHi1jMf4har9qO0Q
	xN4P3c2jCNVrWgtmVM85LS6HpQMemta94o8QKTlHOF2XBKFh5e9XzRLrTp9OBBINQ8Rob
X-Gm-Gg: AZFdTZdOKhgGTpOp9LoAoFCQ8u+xBVinixc5s3HJCmyVR1YBPV/Hzn5FdrahYYSFEgS
	7L8yaKTGQv3xyFveDeRVbyDmz+amU1H3lWvqmbxxHd5TyqORdRhG936CPtQpdAXQ/V95QfonOrk
	vawtsy8iCZQPkgnfUKK3zk4VFZzVckIHLqzymLxOvwlvTFVeZ7NIjqP8az5FoxIbYcuUafC4tLr
	XjVYGrzcZqczL8yPxRhdUgiRrBiyBtbcFSQZjCEk85htsiHCa9drg3Om+01Q8t9hODemyJNqHFz
	RMNT64wEYvDjs7GF912hu2qOAIs0n7PyhgjuKrF5URifvdgaOzW0jVgOiKyX15HzbRnAi3e1Ely
	fUo0Bw3sbt7GFyZmSSyyaJKg51iSmqgshZFO1Bn7UjknKvlJ/ntPLh8jMnuf+10VEB++iETuaWG
	Yy
X-Received: by 2002:a05:6122:e233:b0:5ec:b4ec:e93f with SMTP id 71dfb90a1353d-5f1bfb80d3fmr602062e0c.10.1797517035448;
        Thu, 17 Dec 2026 06:17:15 -0800 (PST)
X-Received: by 2002:a05:6122:e233:b0:5ec:b4ec:e93f with SMTP id 71dfb90a1353d-5f1bfb80d3fmr601994e0c.10.1797517034783;
        Thu, 17 Dec 2026 06:17:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm15822360f8f.44.2026.12.17.06.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:17:14 -0800 (PST)
Date: Thu, 17 Dec 2026 16:17:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 08/14] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
Message-ID: <bvnq5ngyxrqpdz5fsa52hh7fbkdhxkpkjidoiohjxqvxeop6a5@fdk6wcxloiv7>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: p52ndL_Mb_MqvpW1zDA47AtJFhQ-gsEL
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23eeec cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=uvIoIGs-bcT02u1HiTwA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: p52ndL_Mb_MqvpW1zDA47AtJFhQ-gsEL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX3Jg2+GZku1B8
 ItZqbO2zsFbOD3OHdmh3uVwTmNb6wTqRko+6T6jDm3FaFsZE3UbaD1//zIyVqRdjGyW9ktT0DzT
 cY0Q/nHdfnClGDl/lzIM6eSPdms9h8abLY9EBWofP8M2DSfV1VsRJDflP7BhLP6ldNEjompBnoy
 MqYPEhmi6NtO9KCFrSEs+g7F87osDOkCbtYl7rO5NP7iE4uCI/I1HxHQYDePmX28YOw4pu1yRci
 tSbFjqsIljr2lpg6PVL15olKjfPGKYdiCle8WGKUuEiK0TCVs6FP6WsU16edr5RtlwHu04D//2J
 G7EWk6sCvdkGfrSH3jCL2ZpW6vPgxnhqoUD18IMyOxWuwuHNnib8eCfcwV13GmUxGHFZlabVzYy
 HvBB7zAcV3F7a5OfhZzCXRwWcJyG7oW/vCX/QZ/NUZMoZelxmIl5oRVD+/JerzZ4Emhu7OppwRn
 yZ+rwAiY+d+xOVqw9Yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX6BXVlHjRAVfu
 66ScX2x0f0lqOnBFnYyh97x4XLzFNAHuWtFn/FTDQ2lt9o+ZNtZkUozqviCUNgYml9RnKVGO6yT
 NQ0Qhvs7/JtxuKQLfYsXVJTK2oJMwJA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_061717_489051_E9107FDB 
X-CRM114-Status: GOOD (  12.59  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-15 19:14:46, Dmitry Baryshkov wrote:
> The XO clock is optional, but any error getting it is treated as its
> absence, including -EPROBE_DEFER. If the clock provider probes after
> the PHY, the PHY silently falls back to the configuration without the
> external reference: the HS PHY switches to the core clock, the SS PHY
> stops using the reference from the pads and fails to initialize.
> 
> Use devm_clk_get_optional() and fail the probe on errors.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
