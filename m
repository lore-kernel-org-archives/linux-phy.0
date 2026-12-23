Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74BB606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pzWzJ0Mb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+DXvHSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aPuAkbOe4QjJ01lMswpsEG6Dbq5veBfB87+UWRcW4TI=; b=pzWzJ0MbhMmuKXe3dSHtOMIFR4
	r3KPBVCxmbMESaXL5kMzzYwuk4TwOcxqXiefb+XiYOz6DGTngA9mO3en5DE0CGyXtzK1fm8of7S7E
	Ebt1gOHmcjU7Me5TxKFoJtTWsS2fdCB8LA729U385F9JBdKaIy06sQvIBSACQbhj7z5fWHsZRHWJx
	eMAwIGXwsEXPFO9GyyQS/beKyhadeHwb14O8F/car2LY6XXtACQgzRbIA/appTd62CjP2oCpVp0/G
	et+7oGlGxVL+SJVoKv5nYwcEXSRlOcGhHk+WIEFexDbUpG5oDgB88Tc0Rza1gbMo1oMVgWAlNwliE
	u4k6Ajfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPDy-0000000Do6M-1Hrt;
	Wed, 23 Dec 2026 16:29:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPDx-0000000Do6G-17jg
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 16:29:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5AAC660E27;
	Wed, 23 Dec 2026 16:29:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56DE21F000D9;
	Wed, 23 Dec 2026 16:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043396;
	bh=E3a2Pe/bh1Dohsa0J7pYo0MRbbEK7JGiFSYekTSPXko=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y+DXvHSOtFyvnXtTtFFsZdNp9Xi4REdm3mRTGRELov4fgun6SL7HIUZoB/e4EL5FJ
	 47RpWmbC7Oz/dbymHA+uiwaQq1Ll9y3H1Ik1Ge0bd4uagramIemaeB1J82+EfekLQe
	 HLEBrmppT0P6GhCbqiH6sHe50oKMp0VJntd4IobjxTJNHdKMn+m454NDx1QJ4Souah
	 iVKRAEZPVFarcyNw9beeE5XyfB7zlj711bZ7thV29gtkt+UXS9f0nZJB/aOFxMZhIL
	 VQzQGosHd3PnOtAbN0eQyeXLbnkSp7PMhCA9IKyo8S4b1ZvywzWr7E/v/5qs+WtGX0
	 vWDrYdIjooZRg==
Date: Wed, 23 Dec 2026 21:59:49 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, kishon@kernel.org, 
	robh@kernel.org, tony@atomide.com, linux-phy@lists.infradead.org
Subject: Re: [PATCH] phy: cpcap-usb: Fix potential work requeue during removal
Message-ID: <ayv2c8OGnz1qDiyj@debian>
References: <20261203142903.917433-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203142903.917433-1-202300460064@mail.sdu.edu.cn>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMTA6Mjk6MDNQTSArMDgwMCwgVGlhbiBYdWVjaGVuIHdy
b3RlOgo+IEZyb206IFRpYW4gWHVlY2hlbiA8MjAyMzAwNDYwMDY0QG1haWwuc2R1LmVkdS5jbj4K
PiAKPiBBbiBJUlEgdGhyZWFkIGNhbiBwYXNzIHRoZSBhY3RpdmUgY2hlY2sgYmVmb3JlIHJlbW92
YWwgY2xlYXJzIGl0IGFuZAo+IHF1ZXVlIGRldGVjdF93b3JrIGFmdGVyIGNhbmNlbF9kZWxheWVk
X3dvcmtfc3luYygpIHJldHVybnMuIFRoZSB3b3JrCj4gY2FuIHRoZW4gcnVuIGFmdGVyIHRoZSBt
YW5hZ2VkIGRyaXZlciBkYXRhIGhhcyBiZWVuIGZyZWVkLgo+IAo+IERpc2FibGUgdGhlIGRlbGF5
ZWQgd29yayB3aGlsZSBkcmFpbmluZyBpdCBzbyBhIGxhdGUgSVJRIHRocmVhZCBjYW5ub3QKPiBx
dWV1ZSBpdCBhZ2Fpbi4KPiAKPiBGaXhlczogNmQ2Y2U0MGY2M2FmICgicGh5OiBjcGNhcC11c2I6
IEFkZCBDUENBUCBQTUlDIFVTQiBzdXBwb3J0IikKPiBTaWduZWQtb2ZmLWJ5OiBUaWFuIFh1ZWNo
ZW4gPDIwMjMwMDQ2MDA2NEBtYWlsLnNkdS5lZHUuY24+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5h
biBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0g
TWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXg
rq7gr40KCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
