Delivery-date: Fri, 11 Dec 2026 17:37:42 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xc3cs-000vXn-0p
	for lore@lore.pengutronix.de;
	Fri, 11 Dec 2026 17:37:42 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 020392022C4
	for <lore@pengutronix.de>; Fri, 11 Dec 2026 17:37:38 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vCBm5isV;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="b+dJQp/o";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007058;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=EPW8S1Na7YlmYJvY+f7KWztOvOcRb4qEKZdTPcNuIdI=;
	b=V7khi2T9aggda8u4aqpBbaBgIYwGv89dBYcwAoDrPk/r6HIt8bhpeQWmW5s5q+pfFz0Ssq
	vzV+8vdbmnI+2I6/Xx7JvKubZMh99AgQmmt+PnmqgPBWbFWPc2ukq9AMlcwwH7t4ZriUsS
	kxNMjxrf+YkLUB4DNz5LECmz3a9MeSGyFUUA/7rFWc69Y2jyw59utfAPC36rqZ4M7/wegH
	qJT8SEks48PubCEH/Sce0Hp+OR6opBKMdx7ZIkNUQfIDLT1cPAocveTVR0q4hlJkVJp8Io
	+s7FDOtZ37qTGgPQmJb1zYf2+a3k4lh0u/0BdLVUk+P5QRrUKuWDtx7Hj4GnOQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=vCBm5isV;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="b+dJQp/o";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797007058; a=rsa-sha256;
	cv=pass;
	b=LZpkucfm02gN8wWLaN/2BXR1IjoqCP4gEkmnXQ2OU4VwG73GdRX45csTf0Xbkj+uuHvEY0
	erbz0EHm49h5ZyaiedgB5RBAdvtUwziLue2b/a94K8mnknG4wcaYcETgJqYBWKu7tKvqSt
	wQddgAp5nOUkRDm5oBnxjFeJYp/vTgz7p4ekN1G0Ql22g4Co/Czg9iJABZ8K3bpN3AA01n
	WIpTJGoiOE3YR/Mt45E9jGbo0XkxtpxPU2JC1sm92FK8CzqDGXe6lQXM+tzcWUyE6gjt9h
	A0TA4mhfboCxSPNNAU+t19bXPj01Ashc/JNRwt/aoZMDtdjg7BP+V8TDrRPMSw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EPW8S1Na7YlmYJvY+f7KWztOvOcRb4qEKZdTPcNuIdI=; b=vCBm5isVaINL22
	OFaBlMmsDimW/zCB3fryTn2aXdiEDOHpkrw5CmaXaFt9Asv0G9D80hdpUmXC2QIGbNu5LnZNgN7o3
	9BcCC+Zdh+SATJM2Jmiil1YQw+c9IINWZs45u0WJgL9lPDahlS9NtFZGo/e9pxMD/glHywnPcJFMZ
	gJsQHhWL5QAhPRknzeq71TYJdjQapwjfMIPp9z4Je3KXvZq/BtSk8KZFrweICAi2goTEvPfXP+2K/
	ORVcOEUuSm11Gtt9ii7CiUHqO2EDYxb8yo0CItCLDyEMBnzQWHhvjr2xWb07Vmo6Bi2uohFzMJXFZ
	arBv+G62MwCL86cN2vtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3ak-00000001LwO-3ARu;
	Fri, 11 Dec 2026 16:35:30 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3ah-00000001LvT-0vSX
	for barebox@lists.infradead.org;
	Fri, 11 Dec 2026 16:35:29 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A81DF2021C7;
	Fri, 11 Dec 2026 17:35:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797006920;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EPW8S1Na7YlmYJvY+f7KWztOvOcRb4qEKZdTPcNuIdI=;
	b=b+dJQp/of4hH1Dn9b/CB9kmRjpi1Q8OqtMfhKyXaM+FMScCunCDTSk0jST2EDB+BZ4v0qy
	UoQu7bO5Bf6OAf6cqVO/r8iQQXz+r5lr/UP8aJ0U8M099ZBo9LROYIjlg+tESC2Mx0eVZ4
	f8IFjxV3bUmu3CX+lDYGuS2IjUDSLZyDaI93G4l8SNiNGueNJx4YLmfNW+xd7ExMu7iO3a
	UchbLIxKdpg84zU/aRuWtbT0LuXsrv/3ib794IPBx88S2hJURrqWLdj45fhC7MI+qy8O6/
	cF+3X9w2ch7nSAf/MIfZx2LPSrhH0eNNUhd43hZm2Aw5hwib4tCUDUeZvNuEjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797006920;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EPW8S1Na7YlmYJvY+f7KWztOvOcRb4qEKZdTPcNuIdI=;
	b=f+NtPW8fiDlzzC0Hfaiw/M3R6sOJEWNFXXdOW5hb2A4dafDfPSQ6VZ8NfzpEOGWOmyRrTt
	KNL62qnv4/hRpcjxSTDI33n+C9t1LrG8U1Qvk2JaKY+Vjxxm8TJM5smi+RTdcxERY54moS
	SuwIYUHXX8hfOA3wEYrnpXFPWhunElIjru0VcDwdlCfnjtDNa8YP5aiOTmEOy96yPels2i
	ZMgsMcx/MSjIvyW1cHpMZa3aZ/+UzUKgFwCQA3DIDYIxtZnJKcFPehuFKvkWmrZ4Xkn2aa
	zN15VQQK1IAugY0+YvOrTYAFKYzNJ7Fm118zH+Hv/gMKXwgaLkO+lpO8oN1zUg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797006920; a=rsa-sha256;
	cv=none;
	b=daR228xXQ6K34HGgm5UKMDHV7xGayJafTovHHti/SOVqLD17zA+5pXdgzG1w805boxFP7D
	dzbl2oTVNsSQmMm3W3z2TnsTWQRnZDf0qKC6cFblIQa/lJZbemmONM3bLbOINOQ7KTxwSk
	oBx+XSXY0O1hhGzKqATo9FdmtAJhLPsgf5473Jn6gBrxnn+JQ3E/ua6KSpAN/2fyB2F6f3
	pLxJjG8BDdYcyyfaAs1UYTefJzRz9HBpXRiVfaNbqj2JqslQWJDh1FktaMruWmzHlrdDFT
	Dol74EzxpwabYEBBwV9/uHtyJRcpCug6eIVPPusJMPVVfH4qMHghytmC+NFbSQ==
Message-ID: <23fad1ab-a62a-471f-81c0-6619dd8c72ad@pengutronix.de>
Date: Fri, 11 Dec 2026 17:35:20 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: barebox: 2026.11 on ls1026A baesed board failing
To: Renaud Barbier <Renaud.Barbier@ametek.com>,
 Barebox List <barebox@lists.infradead.org>
References: <MN2PR07MB64165327AE77229B58AB49A9EC552@MN2PR07MB6416.namprd07.prod.outlook.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <MN2PR07MB64165327AE77229B58AB49A9EC552@MN2PR07MB6416.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_083527_408268_64EF2773 
X-CRM114-Status: GOOD (  12.08  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Renaud, On 12/9/26 1:36 PM, Renaud Barbier wrote: >
   Hello, > I rebased a BSP from 2026.03 to 2026.11. The board uses a NXP LS1026A
    Is this a typo or is it indeed a LS1026A? 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: 020392022C4
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_RECIPIENTS(0.00)[m:Renaud.Barbier@ametek.com,m:barebox@lists.infradead.org,s:lore@pengutronix.de];
	DMARC_NA(0.00)[pengutronix.de];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 8royhqrc5o1b7a5hq6g4nce3dthw9z3h

Hello Renaud,

On 12/9/26 1:36 PM, Renaud Barbier wrote:
> Hello,
> I rebased a BSP from 2026.03  to 2026.11. The board uses a NXP LS1026A

Is this a typo or is it indeed a LS1026A?

> The board did not reboot and I got the message: !hash mismatch, refusing to decompress

Can you share the whole log? I think you should see the hashes that were
compared. Try also with CONFIG_DEBUG_PBL enabled.

> 
> What could lead to have a hash mismatch? Image build?

If not DMA/memory issues, the image may have been truncated. If it's
TF-A that fails to verify, compare against sha256sum
firmware/ls1046a-bl31.bin.

Another thing that's new is CONFIG_DIGEST_SHA256_ARM64_CE in PBL.

Cheers,
Ahmad

> 
> Thanks.
> Renaud Barbier
> 
> 
> 
> 
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



