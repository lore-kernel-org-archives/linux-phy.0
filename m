Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC89606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 05:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5E7s4pd7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZOe6/eA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eezRpxKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2hKv1pGrhUf+HqoDQ6BsMWECuzabTTWSWMTHeWzSukA=; b=5E7s4pd7kc+CGgc00HguiDAGKa
	8WCX3mXe0qYKMqCsLE5pV6oOXq+YUw+jto+L3CTUlq52pkrrUMCG6BTf8Wxi8OzlJWQAYpsMD3h7r
	pMivYyaDd/kXi+H5jzAx1tmbyCmg1P2RIP74QzKFTckphl0fO66P5+YuptysrzWf9LN1Qa2OH7o3C
	K9PCJ1LNbKTef3W+URcjUB7sp92jtsrulr6RHRu4Pny6S1WZ7Wq2TWPxRzsNw9atdL8PGqFiqYWhA
	tPLam8S1GqD1D1zajhHOGvG+deP+pgrYOgtD5vVYcW0F0MH1ne9tZcV2qhi3dm34+lLS44EIQ4YKU
	Mx16kSoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen64-000000046cc-3pIc;
	Sat, 19 Dec 2026 05:35:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen61-000000046c0-0K9l
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 05:35:07 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ4Bomb2387966
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 05:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=; b=FZOe6/eAfvRRgY0/
	yaRiSIxwPQp5RXI8SSOOSxZsAV5iHGKz/1kPeKO64BTm3y/u43x29nvkYqIn1Ch/
	rhPkN9CEBfKRMdG4BAOIDXNmnGjkQkt7XpCN6cSymwpiXpexJBHgaP/06L/eK/3b
	U/YEFP6EKzRkYV/ENO14giQLmg+eIz4ca/gbnc1F7qu7woFX0hF3Ip8uNoLI8/hL
	g+K0+/gjnajbxal2oiRLUhC7j1o0cQ82Of9Ba87UnEajVsy2kvB1F+FH84lTMAad
	Z04wxkOPLtXSUNEtqsrXdcbhxKYtHbyZ8iLyn+Zc66eLJa+k6V8hBzu5soaxFZbK
	NGt5NQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf84un-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 05:35:02 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836c416b236so45384987b3.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 21:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797658502; x=1798263302; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=eezRpxKyYtNDapEfd9DwH9k0Z0r5ibsA/JtJJrr7lqU9AJnfnGlDVOjO9jIi1+8j8x
         o02HXoIJgW5d0VI1jfhkCEKOGqZSxXMBW7o89ZTetPFe82eIw5JaAo2p/HU2Iva+Ytw7
         BlQXNXM3lxbitavZfMJxxzgUxJ/Z53/fkts7uIahcsQXtX71sfD+TfTZLuvdzDm7Go5/
         Eqq07R+r1ngC0l8oFZFZDe+VYASmV89tnQjI8TMxyNZdbZZ58zxqDjQknipvCyUXdLvK
         X4AoyArjNxT1EOIC0J/gpQdmYLnZN/8+PY1cmpCzO31wtjsW1BEfnNrXa+nYMOkg3CQg
         XBqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658502; x=1798263302;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=CxkYSZq770Rweg8P1uW0Inv136ZBpCGHl0M1cUbGk3sx+MEOf1or9imaG+5kN92h+a
         iV7E7ByZ1RgRloax4Eg3vQu5h64n9TvEMaFgnk1FgbYXnPvFafWCYdN/KvPtlWA3Q+Cp
         +oC16yAmN973CAEooUhgTzLbA1EuVNuBzcCj7TJ8C5/sbYCILHzrz5uuSe7b/6/beebX
         o65ivCdv7G8pdt3YxiOWZx2iRAyS2Z5Lb98HMHJgRqwIGsFG2tdt1heQPrjGSbRuMMbz
         KTBGixcRC3MkUDWUJqynZ82OzgtPGF/hL5fxApjUmLxVMCevoSDDBHvImxk1DLEW05nQ
         F36g==
X-Forwarded-Encrypted: i=1; AL+hErFu4Zp7CpyNEzAkP+pRs9+m8ajDk5FwDt/H8eTmmT04pQeeL7pybUEwm5e5ExaSopuyIQiQWWaYC+I=@lists.infradead.org
X-Gm-Message-State: AB4q+uFVgkgMHPRk2PEpqxXlIwWEBxjZ8+oY4mi/afFjE9bvybgrny95
	eiZU1N100CE6BoB4TeMRgVcIAOJmexWLXY2Uln5y2k38wJJqWv16ubIUjY7fEau894I8xJTHW+I
	F5RUhhwO1VR6oNj+VbfyiRtqSSBN3pfLO5gCeo3DThBQ+d2M8SCKjSVWUCL8t1uDpG7wgcvVorZ
	3n
X-Gm-Gg: AZFdTZcCMwAl9ceBCBeJzTYzkWJTH0Mt0daVhMy/VrCy17YL6TiOZ0mBTYrCAZLUg/h
	ApCeLLero4bylDtRV9C13QAzQmji8w2MbNBbUUAlyJnoTxzId233zbQgEgZimyy4wVBRnmTYUCC
	utGPHH8f4+76tNJa4/SkLbbY3geWXy/tceRnegNE/yf+xshHTxzZ0E2SfdXvnWQmmvdl46ExG49
	fhxjhac5tYbeAyLFhBas/6ZEASDltikEme63gt0iOvzaI16YFRvwPu8ag2XYKukOt8uoSlI1epu
	ikvZrr65iSAGGTs7jmr0C9SCuaMEQukbxE37tEPgJv88ag5Vjd5IS2ExdFkNnadjNJu2WIprUNh
	Lz92YQzxZYMWT1HU77lp74mzMQIdkQXlCCNDmcH6ZoIH5xWvODBZqFwZ4QVjKLARHnrR50ach08
	jy1g4KaWYFhAgFEQEw16rmWjbe5uWFpm5kN3rpfcwulcGB+eACBW4xZmQ=
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368827b3.18.1797658501784;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368697b3.18.1797658501234;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm4886087b3.4.2026.12.18.21.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:35:00 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence check
Date: Sat, 19 Dec 2026 00:34:58 -0500
Message-ID: <179765849852.99107.5765493967594283929@oss.qualcomm.com>
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: IWEzZT9dw7OTvDAJINNi9varCcO09d6d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAyMCBTYWx0ZWRfXwmaFJqyNS3zg
 aqyWAaH8DZqPvvCipReJPeuxFg0LWCccIzgr+LHf8j7IaENoI+GIWgeDxAUebtQaEXT0V/HjybW
 rMS11Pz3kSkd9InMVACW6oTGiW0EOfM=
X-Proofpoint-GUID: IWEzZT9dw7OTvDAJINNi9varCcO09d6d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAyMCBTYWx0ZWRfX4bAuGaZVbKlS
 os0C7tPIKd3JKbks0un9hyWYiRGC/8OvnbkEUzJKeZ/CTBVAcTMCBZxAOoRti9D47nMZ9KSieiq
 xxUYQCwWqlszbEFD0sQ62EbWGRyEz8vSb4XLZzfuwTbEMtpeonRtNzjV1Tk6bXV+cYqQAag6gvI
 fkQcdN7qjsvisIsVvzJoTIs2aOPTuD2MTW7zB03IKsrTIgs8K+NUHN6EecXEjSGj92ulVWICRTf
 G9/dTXG/wyO/JmUgIEWq8Op2q8Dw3pW3/+LM0XhZIaxys4WLmrlmkOjQl8g3Z930V9f+ApoRoxD
 FQYidtpB0xJTefvlzNI6VBnRc1xFlxbu21RriGGXJlBAcyYnNVRmMFFbHmtA3PePNOu70TmNItz
 JHsTBTh8nBon4BINfbQL5dGKATZxuZxHJB8PpRQPq9ouTn2pn4WktSI6sqXEr7zJk+/lkmhGevk
 PXiscsjGPHNwmf439mw==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b261786 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=3D7MTVxNr7XaWXFEu6YA:9 a=CjuIK1q_8ugA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1011 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213505_493289_6691097C 
X-CRM114-Status: UNSURE (   9.18  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:48:31PM -0800, Elson Serrao wrote:
> The driver decides whether to clear the AON toggle enable bits by using
> the USB AON toggle enable register offset as a presence indicator. On V10
> PHYs, that register resides at offset 0x00 in the COM AON register space,
> causing the check to evaluate false. As a result, the AON toggle bits are
> never cleared.

Tested in USB device mode (reverse orientation) on Hawi MTP. Without
this patch USB3 stays stuck in Rx.Detect and falls back to high-speed;
with it applied a configfs gadget enumerates at SuperSpeedPlus.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
